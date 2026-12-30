param(
    [Parameter(Mandatory=$true)][string]$PptxPath,
    [string]$Slides = "",
    [string]$OutDir = "",
    [switch]$SkipPowerPointCom
)

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Xml

$PptxPath = (Resolve-Path $PptxPath).Path
if (-not $OutDir) { $OutDir = Join-Path ([System.IO.Path]::GetDirectoryName($PptxPath)) "qa_previews" }
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }

$zip = [System.IO.Compression.ZipFile]::OpenRead($PptxPath)

# ==============================================================================
# 0. Map True Presentation Page Order (1..N) -> Underlying ppt/slides/slideX.xml
# ==============================================================================
$pageToSlideEntry = @{}
$presEntry = $zip.GetEntry("ppt/presentation.xml")
$presRelsEntry = $zip.GetEntry("ppt/_rels/presentation.xml.rels")
if ($presEntry -and $presRelsEntry) {
    $srP = New-Object System.IO.StreamReader($presEntry.Open()); $pXml = [xml]$srP.ReadToEnd(); $srP.Close()
    $srR = New-Object System.IO.StreamReader($presRelsEntry.Open()); $prXml = [xml]$srR.ReadToEnd(); $srR.Close()
    $ridToTarget = @{}
    foreach ($rel in $prXml.Relationships.Relationship) { $ridToTarget[$rel.Id] = $rel.Target }
    $pNs = New-Object System.Xml.XmlNamespaceManager($pXml.NameTable)
    $pNs.AddNamespace("p", "http://schemas.openxmlformats.org/presentationml/2006/main")
    $pNs.AddNamespace("r", "http://schemas.openxmlformats.org/officeDocument/2006/relationships")
    $idx = 1
    foreach ($sldId in $pXml.SelectNodes("//p:sldIdLst/p:sldId", $pNs)) {
        $rid = $sldId.GetAttribute("id", "http://schemas.openxmlformats.org/officeDocument/2006/relationships")
        if ($ridToTarget.ContainsKey($rid)) {
            $tgt = ($ridToTarget[$rid] -replace '^/+', '')
            if ($tgt -notlike "ppt/*") { $tgt = "ppt/$tgt" }
            $pageToSlideEntry[$idx] = $tgt
            $idx++
        }
    }
}

$totalPages = $pageToSlideEntry.Count
$targetPages = if ($Slides) {
    @($Slides.Split(',') | ForEach-Object { [int]$_.Trim() })
} else {
    @(1..$totalPages)
}

# ==============================================================================
# 1. Engineering Integrity Audit: Broken .rels + Bad <p:pic> + AI-Slop Metrics
# ==============================================================================
$brokenRels = 0
$allNames = @($zip.Entries | ForEach-Object { $_.FullName })
foreach ($e in ($zip.Entries | Where-Object { $_.FullName -match '\.rels$' })) {
    $sr = New-Object System.IO.StreamReader($e.Open()); $rXml = [xml]$sr.ReadToEnd(); $sr.Close()
    $baseDir = Split-Path (Split-Path $e.FullName -Parent) -Parent
    foreach ($rel in $rXml.Relationships.Relationship) {
        if ($rel.TargetMode -eq "External") { continue }
        $combined = if ($baseDir) { "$baseDir/$($rel.Target)" } else { $rel.Target }
        $parts = New-Object System.Collections.Generic.List[string]
        foreach ($seg in ($combined -replace '\\','/').Split('/')) {
            if ($seg -eq '' -or $seg -eq '.') { continue }
            if ($seg -eq '..') { if ($parts.Count -gt 0) { $parts.RemoveAt($parts.Count - 1) } } else { $parts.Add($seg) }
        }
        $resolved = $parts -join '/'
        if ($allNames -notcontains $resolved) {
            Write-Output "BROKEN REL: $($e.FullName) -> $($rel.Target) (resolved: $resolved)"
            $brokenRels++
        }
    }
}

$badPics = 0
Write-Output "=== ENGINEERING & ANTI-AI-SLOP METRICS ==="
Write-Output "Broken relationships across entire deck: $brokenRels"
foreach ($pNum in $targetPages) {
    if (-not $pageToSlideEntry.ContainsKey($pNum)) { continue }
    $entryPath = $pageToSlideEntry[$pNum]
    $sEntry = $zip.GetEntry($entryPath)
    if (-not $sEntry) { continue }
    $slideFileName = [System.IO.Path]::GetFileName($entryPath)
    $sr = New-Object System.IO.StreamReader($sEntry.Open()); $sXml = [xml]$sr.ReadToEnd(); $sr.Close()
    $ns = New-Object System.Xml.XmlNamespaceManager($sXml.NameTable)
    $ns.AddNamespace("p", "http://schemas.openxmlformats.org/presentationml/2006/main")
    $ns.AddNamespace("a", "http://schemas.openxmlformats.org/drawingml/2006/main")

    # Verify pic rIds against the exact slideX.xml.rels
    $relMap = @{}
    $rEntry = $zip.GetEntry("ppt/slides/_rels/$slideFileName.rels")
    if ($rEntry) {
        $srR = New-Object System.IO.StreamReader($rEntry.Open()); $rXml = [xml]$srR.ReadToEnd(); $srR.Close()
        foreach ($rel in $rXml.Relationships.Relationship) { $relMap[$rel.Id] = $rel.Type }
    }
    foreach ($pic in $sXml.SelectNodes("//p:pic", $ns)) {
        $rid = $pic.SelectSingleNode(".//a:blip", $ns).GetAttribute("embed", "http://schemas.openxmlformats.org/officeDocument/2006/relationships")
        if (-not $relMap.ContainsKey($rid) -or $relMap[$rid] -notmatch 'relationships/image') {
            Write-Output "BAD PIC Page $pNum ($slideFileName) : $rid -> $($relMap[$rid])"
            $badPics++
        }
    }

    $shdwCount = $sXml.SelectNodes("//a:outerShdw", $ns).Count
    $fracFonts = @($sXml.SelectNodes("//a:rPr[@sz]", $ns) | Where-Object { ([int]$_.sz % 100) -ne 0 } | ForEach-Object { [double]$_.sz / 100.0 } | Sort-Object -Unique)
    $chars     = (($sXml.SelectNodes("//a:t", $ns) | ForEach-Object { $_.InnerText }) -join " ").Length
    $fracNote  = if ($fracFonts.Count -gt 0) { "FracFonts=[$($fracFonts -join ',')]" } else { "Fonts=IntegerOK" }
    Write-Output "  Page $pNum ($slideFileName) : Chars=$chars | OuterShadows=$shdwCount | $fracNote"
}
Write-Output "Bad <p:pic> references: $badPics"
$zip.Dispose()

# ==============================================================================
# 2. True PowerPoint HD PNG Export (Silent COM Automation with Safe Fallback)
# ==============================================================================
$exportedViaPpt = $false
if (-not $SkipPowerPointCom) {
    $pptApp = $null; $pres = $null
    try {
        $pptApp = New-Object -ComObject PowerPoint.Application
        # Open ReadOnly=msoTrue(-1), Untitled=msoFalse(0), WithWindow=msoFalse(0)
        $pres = $pptApp.Presentations.Open($PptxPath, -1, 0, 0)
        foreach ($pNum in $targetPages) {
            if ($pNum -ge 1 -and $pNum -le $pres.Slides.Count) {
                $outPng = Join-Path $OutDir ("slide_{0}_hd.png" -f $pNum)
                $pres.Slides.Item($pNum).Export($outPng, "PNG", 1920, 1080)
                Write-Output "HD PowerPoint Export: $outPng"
            }
        }
        $exportedViaPpt = $true
    } catch {
        Write-Output "PowerPoint COM export unavailable ($($_.Exception.Message)); falling back to GDI+ XML preview."
    } finally {
        if ($pres) { try { $pres.Close() } catch {} ; [System.Runtime.InteropServices.Marshal]::ReleaseComObject($pres) | Out-Null }
        if ($pptApp) { try { $pptApp.Quit() } catch {} ; [System.Runtime.InteropServices.Marshal]::ReleaseComObject($pptApp) | Out-Null }
        [GC]::Collect(); [GC]::WaitForPendingFinalizers()
    }
}

# ==============================================================================
# 3. Fallback GDI+ Wireframe Preview (aligned to Presentation Page Order!)
# ==============================================================================
if (-not $exportedViaPpt) {
    $zip2 = [System.IO.Compression.ZipFile]::OpenRead($PptxPath)
    $imgW = 1600; $imgH = 900; $sx = $imgW / 13.333333; $sy = $imgH / 7.5
    foreach ($pNum in $targetPages) {
        if (-not $pageToSlideEntry.ContainsKey($pNum)) { continue }
        $e = $zip2.GetEntry($pageToSlideEntry[$pNum])
        if (-not $e) { continue }
        $sr = New-Object System.IO.StreamReader($e.Open()); $xml = [xml]$sr.ReadToEnd(); $sr.Close()
        $ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
        $ns.AddNamespace("p", "http://schemas.openxmlformats.org/presentationml/2006/main")
        $ns.AddNamespace("a", "http://schemas.openxmlformats.org/drawingml/2006/main")
        $bmp = New-Object System.Drawing.Bitmap($imgW, $imgH)
        $g = [System.Drawing.Graphics]::FromImage($bmp); $g.Clear([System.Drawing.Color]::White)
        foreach ($sp in $xml.SelectNodes("//p:spTree/p:sp", $ns)) {
            $off = $sp.SelectSingleNode("p:spPr/a:xfrm/a:off", $ns); $ext = $sp.SelectSingleNode("p:spPr/a:xfrm/a:ext", $ns)
            if (-not $off -or -not $ext) { continue }
            $x = [float]([double]$off.x/914400*$sx); $y = [float]([double]$off.y/914400*$sy)
            $w = [float]([double]$ext.cx/914400*$sx); $h = [float]([double]$ext.cy/914400*$sy)
            $fc = $sp.SelectSingleNode("p:spPr/a:solidFill/a:srgbClr", $ns)
            if ($fc) { $br = New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml("#"+$fc.val)); $g.FillRectangle($br,$x,$y,$w,$h); $br.Dispose() }
            $lc = $sp.SelectSingleNode("p:spPr/a:ln/a:solidFill/a:srgbClr", $ns)
            if ($lc) { $pn = New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml("#"+$lc.val), 1.2); $g.DrawRectangle($pn,$x,$y,$w,$h); $pn.Dispose() }
        }
        $outPng = Join-Path $OutDir ("slide_{0}_fallback.png" -f $pNum)
        $bmp.Save($outPng, [System.Drawing.Imaging.ImageFormat]::Png); $g.Dispose(); $bmp.Dispose()
        Write-Output "Fallback Preview: $outPng"
    }
    $zip2.Dispose()
}
