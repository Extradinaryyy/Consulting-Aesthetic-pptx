#!/usr/bin/env python3
"""
Cross-platform (macOS / Linux / Windows) OpenXML QA & Visual Export Helper
for Consulting-aesthetic-pptx.

Validates:
  - 0 broken internal .rels across the entire .pptx archive
  - 0 invalid <p:pic> image relationship targets
  - 0 outer drop shadows (<a:outerShdw>)
  - Strict integer font sizes (no fractional .5pt drift)
  - Exact Presentation Page Order (1..N) -> underlying ppt/slides/slideX.xml mapping
  - Extracts ppt/theme/theme1.xml (<a:clrScheme>) palette for Layer 0 lock verification

Optional HD PNG rendering on macOS/Linux:
  - Uses LibreOffice (`soffice --headless --convert-to pdf`) + `pdftoppm -png -r 150`
    when available on PATH.
"""

import argparse
import os
import posixpath
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET
import zipfile

NS = {
    "p": "http://schemas.openxmlformats.org/presentationml/2006/main",
    "a": "http://schemas.openxmlformats.org/drawingml/2006/main",
    "r": "http://schemas.openxmlformats.org/officeDocument/2006/relationships",
    "rel": "http://schemas.openxmlformats.org/package/2006/relationships",
}
R_ID_ATTR = "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id"
R_EMBED_ATTR = "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}embed"


def map_pages_to_slides(zf: zipfile.ZipFile) -> dict[int, str]:
    """Map 1-based presentation display page order to ppt/slides/slideX.xml."""
    mapping: dict[int, str] = {}
    if "ppt/presentation.xml" not in zf.namelist() or "ppt/_rels/presentation.xml.rels" not in zf.namelist():
        return mapping

    pres_root = ET.fromstring(zf.read("ppt/presentation.xml"))
    rels_root = ET.fromstring(zf.read("ppt/_rels/presentation.xml.rels"))
    rid_to_target = {
        el.attrib.get("Id", ""): el.attrib.get("Target", "")
        for el in rels_root.findall("rel:Relationship", NS)
    }

    idx = 1
    for sld_id in pres_root.findall(".//p:sldIdLst/p:sldId", NS):
        rid = sld_id.attrib.get(R_ID_ATTR, "")
        tgt = rid_to_target.get(rid, "").lstrip("/")
        if tgt:
            if not tgt.startswith("ppt/"):
                tgt = f"ppt/{tgt}"
            mapping[idx] = posixpath.normpath(tgt)
            idx += 1
    return mapping


def print_theme_palette(zf: zipfile.ZipFile) -> None:
    if "ppt/theme/theme1.xml" not in zf.namelist():
        return
    root = ET.fromstring(zf.read("ppt/theme/theme1.xml"))
    scheme = root.find(".//a:clrScheme", NS)
    if scheme is None:
        return
    print(f"=== THEME PALETTE ({scheme.attrib.get('name', 'Unnamed')}) ===")
    for child in scheme:
        tag = child.tag.split("}")[-1]
        srgb = child.find("a:srgbClr", NS)
        sysc = child.find("a:sysClr", NS)
        if srgb is not None:
            print(f"  {tag:<10} = #{srgb.attrib.get('val', '')}")
        elif sysc is not None:
            print(f"  {tag:<10} = #{sysc.attrib.get('lastClr', sysc.attrib.get('val', ''))}")


def validate_pptx(pptx_path: str, slides_arg: str = "") -> list[int]:
    with zipfile.ZipFile(pptx_path, "r") as zf:
        all_names = set(zf.namelist())
        page_map = map_pages_to_slides(zf)

        print_theme_palette(zf)

        broken_rels = 0
        for name in all_names:
            if not name.endswith(".rels"):
                continue
            rel_root = ET.fromstring(zf.read(name))
            base_dir = posixpath.dirname(posixpath.dirname(name))
            for rel in rel_root.findall("rel:Relationship", NS):
                if rel.attrib.get("TargetMode") == "External":
                    continue
                target = rel.attrib.get("Target", "").replace("\\", "/")
                resolved = posixpath.normpath(posixpath.join(base_dir, target)) if base_dir else posixpath.normpath(target)
                if resolved not in all_names:
                    print(f"BROKEN REL: {name} -> {target} (resolved: {resolved})")
                    broken_rels += 1

        target_pages = (
            [int(x.strip()) for x in slides_arg.split(",") if x.strip()]
            if slides_arg
            else sorted(page_map.keys())
        )

        bad_pics = 0
        print("=== ENGINEERING & ANTI-AI-SLOP METRICS ===")
        print(f"Broken relationships across entire deck: {broken_rels}")

        for p_num in target_pages:
            slide_path = page_map.get(p_num)
            if not slide_path or slide_path not in all_names:
                continue
            slide_file = posixpath.basename(slide_path)
            s_root = ET.fromstring(zf.read(slide_path))

            rel_path = f"ppt/slides/_rels/{slide_file}.rels"
            rel_types: dict[str, str] = {}
            if rel_path in all_names:
                r_root = ET.fromstring(zf.read(rel_path))
                for rel in r_root.findall("rel:Relationship", NS):
                    rel_types[rel.attrib.get("Id", "")] = rel.attrib.get("Type", "")

            for pic in s_root.findall(".//p:pic", NS):
                blip = pic.find(".//a:blip", NS)
                if blip is not None:
                    rid = blip.attrib.get(R_EMBED_ATTR, "")
                    if rid not in rel_types or "relationships/image" not in rel_types[rid]:
                        print(f"BAD PIC Page {p_num} ({slide_file}): {rid} -> {rel_types.get(rid)}")
                        bad_pics += 1

            shdw_count = len(s_root.findall(".//a:outerShdw", NS))
            frac_fonts = sorted({
                int(rpr.attrib["sz"]) / 100.0
                for rpr in s_root.findall(".//a:rPr", NS)
                if "sz" in rpr.attrib and int(rpr.attrib["sz"]) % 100 != 0
            })
            chars = len(" ".join(t.text or "" for t in s_root.findall(".//a:t", NS)))
            font_note = f"FracFonts={frac_fonts}" if frac_fonts else "Fonts=IntegerOK"
            print(f"  Page {p_num} ({slide_file}) : Chars={chars} | OuterShadows={shdw_count} | {font_note}")

        print(f"Bad <p:pic> references: {bad_pics}")
        return target_pages


def render_with_libreoffice(pptx_path: str, out_dir: str, target_pages: list[int]) -> None:
    soffice = shutil.which("soffice") or shutil.which("libreoffice")
    pdftoppm = shutil.which("pdftoppm")
    if not soffice or not pdftoppm:
        print("LibreOffice/pdftoppm not found on PATH; skipping PNG export (use validate_and_render.ps1 on Windows with PowerPoint).")
        return

    os.makedirs(out_dir, exist_ok=True)
    subprocess.run([soffice, "--headless", "--convert-to", "pdf", "--outdir", out_dir, pptx_path], check=True)
    pdf_path = os.path.join(out_dir, os.path.splitext(os.path.basename(pptx_path))[0] + ".pdf")
    for p_num in target_pages:
        prefix = os.path.join(out_dir, f"slide_{p_num}_hd")
        subprocess.run([pdftoppm, "-png", "-r", "150", "-f", str(p_num), "-l", str(p_num), "-singlefile", pdf_path, prefix], check=True)
        print(f"HD LibreOffice Export: {prefix}.png")


def main() -> int:
    parser = argparse.ArgumentParser(description="Cross-platform Consulting-aesthetic-pptx validator & renderer.")
    parser.add_argument("pptx_path", help="Path to target .pptx file")
    parser.add_argument("--slides", default="", help="Comma-separated 1-based presentation page numbers (e.g. '1,2')")
    parser.add_argument("--out-dir", default="", help="Output directory for PNG previews")
    parser.add_argument("--render", action="store_true", help="Attempt LibreOffice + pdftoppm PNG rendering")
    args = parser.parse_args()

    pptx_path = os.path.abspath(args.pptx_path)
    out_dir = args.out_dir or os.path.join(os.path.dirname(pptx_path), "qa_previews")
    target_pages = validate_pptx(pptx_path, args.slides)
    if args.render:
        render_with_libreoffice(pptx_path, out_dir, target_pages)
    return 0


if __name__ == "__main__":
    sys.exit(main())
