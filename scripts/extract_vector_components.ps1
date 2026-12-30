param(
    [Parameter(Mandatory=$true)][string]$SourcePptx,
    [Parameter(Mandatory=$true)][int]$SlideNumber,
    [Parameter(Mandatory=$true)][string]$OutXmlPath,
    [string]$FilterGeom = "custGeom" # "custGeom", "trapezoid", or "all"
)

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.Xml

$zip = [System.IO.Compression.ZipFile]::OpenRead($SourcePptx)
$entry = $zip.GetEntry("ppt/slides/slide$SlideNumber.xml")
if (-not $entry) {
    $zip.Dispose()
    throw "Slide $SlideNumber not found in $SourcePptx"
}

$sr = New-Object System.IO.StreamReader($entry.Open())
$xml = [xml]$sr.ReadToEnd()
$sr.Close()
$zip.Dispose()

$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace("p", "http://schemas.openxmlformats.org/presentationml/2006/main")
$ns.AddNamespace("a", "http://schemas.openxmlformats.org/drawingml/2006/main")

$xpath = switch ($FilterGeom) {
    "custGeom"  { "//p:sp[p:spPr/a:custGeom]" }
    "trapezoid" { "//p:sp[p:spPr/a:prstGeom[@prst='trapezoid']]" }
    default     { "//p:sp[p:spPr/a:xfrm]" }
}

$nodes = $xml.SelectNodes($xpath, $ns)
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
[void]$sb.AppendLine("<extractedComponents source=`"$([System.IO.Path]::GetFileName($SourcePptx))`" slide=`"$SlideNumber`" filter=`"$FilterGeom`" count=`"$($nodes.Count)`">")
foreach ($n in $nodes) {
    [void]$sb.AppendLine($n.OuterXml)
}
[void]$sb.AppendLine("</extractedComponents>")

$dir = Split-Path $OutXmlPath -Parent
if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
$utf8 = [System.Text.UTF8Encoding]::new($false)
[System.IO.File]::WriteAllText($OutXmlPath, $sb.ToString(), $utf8)
Write-Output "Extracted $($nodes.Count) '$FilterGeom' shapes from Slide $SlideNumber -> $OutXmlPath"
