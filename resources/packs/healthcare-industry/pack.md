# Domain Pack: Healthcare & HKEX IPO Industry Reports (`healthcare-industry`)

Activate this pack when creating or editing healthcare, IVD, medical imaging, or HKEX IPO industry report decks.

---

## 1. Brand Tokens & Canvas Safe Zones (`13.333" × 7.500"` Widescreen 16:9)

- **Default Deck Mode**: `Read-Deck` (independent reading without a speaker; high clinical/commercial granularity).
- **Fonts**: `Poppins` (Latin) + `思源黑体 CN` (EA). *(Note: `Poppins` is ~10–12% wider than `Calibri` — always reserve horizontal text buffer.)*
- **Native Placeholders**: Inherit `<p:ph type="ctrTitle"/>` and `<p:ph type="body" idx="1"/>` verbatim from the slide layout (`<p:spPr/>`). Keep Action Titles to 1 concise line when using native placeholders; begin main content at `y ≥ 1.90"` (`≥ 2.08"` if title wraps to 2 lines).
- **Horizontal Safe Zone**: `x = 0.37"` to `12.96"` (`w = 12.59"`). Bottom margin stops cleanly above the slide footer (`y ≤ 6.88"`).
- **Strict Integer Font Sizes**: `11pt` section/table headers, `10pt` primary body, `9pt` minimum for sub-labels/compact tables (avoid `.5pt` drift).
- **Semantic Color Mapping (Always Check `ppt/theme/theme1.xml` First!)**:
  - **CRITICAL**: Different project templates carry different `<a:clrScheme>` palettes (e.g., an all-blue corporate palette uses `dk1=#323232`, `accent1/2=#00284C` Deep Navy, `accent3=#0244B6` Royal Blue, `accent4=#0167FF` Bright Azure, `accent5/6=#E93D43` Crimson Red — with **zero orange**; whereas certain older decks used `#FF9600` orange). **Always read `ppt/theme/theme1.xml` and reference slides first, confirm allowed accent colors with the user, and NEVER inject `#FF9600` orange into a deck that does not already use it!**
  - `Neutral Canvas`: `#FFFFFF`, Primary text `#262626` / `#323232`, Muted `#595959`, Hairlines `#D9D9D9` / `#E4E4E4` (`0.25–0.75pt`)
  - `Primary Brand`: Deep Navy `#00284C` / `#01225B` / `#20396D`; Secondary Slate/Royal Blue `#0244B6` / `#2E5B88` / `#5B82A8`
  - `Soft Tint`: Ice Blue `#EDF5FC` / `#DCEAF7`, Soft Slate `#F7F9FB` / `#F2F2F2`
  - `Focal Accent` *(Single Focal Rule — ≤5% canvas, strictly locked to the active deck's Theme Colors or user-confirmed palette)*: e.g., Theme Bright/Royal Blue `#0167FF` / `#0244B6` (for all-blue corporate decks), Theme Crimson `#E93D43` / `#C00000` (only when user permits red focal accents, never routine body text), or `#FF9600` *only* if already present in the target deck's theme/reference slides.
- **Sources**: Store full citations, Chinese policy titles, and NMPA/FDA registration numbers cleanly in **Speaker Notes** (`notesSlide*.xml`) unless the deck explicitly uses on-slide bottom footers.

---

## 2. HKEX & Medical Regulatory Compliance Guardrails

1. **Pathology Gold Standard**: Never claim blood-based IVD, liquid biopsy (ctDNA/CTC/CAC/methylation), or imaging replaces tissue histopathology or endoscopy for primary cancer diagnosis.
2. **AI-Assisted Framing**: Always frame AI medical imaging as *AI-assisted triage, lesion detection, workflow efficiency, or decision support* — never as autonomous clinical diagnosis.
3. **Evidence Rigor**: Distinguish *retrospective case-control performance* from *prospective real-world screening utility*; cite guideline years (e.g., NHC 2024, CSCO, NCCN) accurately in Speaker Notes.

---

## 3. Domain Schematic Rules (BioRender-Grade Medical Illustrations)

When explaining biological/molecular mechanisms (serum markers, ctDNA, DNA methylation, miRNA) or physical procedures (endoscopy, CT AI contouring, biopsy modalities):
- Prefer a **bespoke, publication-grade flat-vector medical schematic** (`16:9` aspect ratio, pure `#FFFFFF` background, **zero embedded text or watermarks**) over generic abstract icons.
- **Natural Journal-Grade Palette (Do Not Force Monochrome Blue)**: Slide text, tables, and structural bars already carry navy/blue; therefore, medical schematics should use **low-saturation, Nature/BioRender-style natural biological tones** (soft peach/sand epithelium, muted terracotta muscle, dusty plum/teal tumor cells, muted crimson vessels, sage/amber biomarkers) to authentically convey biological meaning and bring executive visual warmth — avoiding garish neon colors while breaking monochrome monotony.
- Convert generated images to standard `.png` before embedding into `ppt/media/` and allocate non-colliding `rId10+` IDs.

---

## 4. Reference Healthcare Slide Benchmark Catalog (Anonymized)

Use these anonymized structural benchmarks as references when routing Layer 2 topologies:

| Benchmark Slide | True Logical Topology | Hero Visual & Structural Signature | Density / Fingerprint | Reusable Asset |
| :--- | :--- | :--- | :--- | :--- |
| **S17** (Cancer Liquid Biopsy) | Sensitivity spectrum across clinical stages | Custom teardrop/drop progression + bottom dashed clinical callout | Read-Deck (`2,993` chars; `0.5pt` & `2pt` lines) | `components/s17_teardrops.xml` |
| **S24** (Gene Sequencing) | Generational technology evolution | Multi-generation progression with 13 small concrete principle diagrams + `#FF9600` accent | `1,631` chars; 13 micro-schematics | Reference |
| **S26** (Sequencing Workflow) | End-to-end technical pipeline | Dense multi-step chevron/node workflow (`Sample Prep → Bioinformatics`) | `2,641` chars; `0.5pt` lines; `shdw=0` | Reference |
| **S30** (AI Imaging Diagnosis) | Multi-system organ coverage + matrix | Curved arc/orbital diagram paired with clean structured table | `2,337` chars; `0.75–1pt` lines; `shdw=0` | Reference |
| **S34** (Entry Barriers) | **Core + 4 Surrounding Pillars** | **4 interlocking `<a:custGeom>` pinwheel petals (`01.–04.`)** + completely **borderless** left/right prose | `2,442` chars; `0.5–0.75pt`; `shdw=0` | `components/s34_pinwheel.xml` |
| **S38** (Cancer Management) | **Closed-Loop Oncology Lifecycle** | Full-width cellular progression + stage callouts + vector icon flow + **U-turn resistance re-sequencing loop** | `1,242` chars; `0.5pt` & `2pt` arrows; `shdw=0` | Reference |
| **S39** (Screening Development) | Chronological multi-modal evolution | Serpentine/U-turn timeline with numbered dark navy nodes | `3,532` chars; `shdw=0` | Reference |
| **S40** (Screening Tech Comparison) | Technology spectrum comparison | Organ-level to molecular progression with 10 concrete modality/organ diagrams | `1,436` chars; 10 domain icons; `shdw=0` | Reference |
| **S42** (Top 10 Cancer Incidence) | Epidemiological ranking & trend | High-density native multi-series ranking visual (`shdw=0`) | `1,916` chars; `0.5–1pt` lines | Reference |
| **S43** (Payment Mechanisms) | Multi-payer comparison table | Crisp borderless native table (`sysDash` subtle dividers) + 6 payer icons | `2,090` chars; `shdw=0` | Reference |
| **S54** (Post-op MRD Surveillance) | Clinical monitoring trajectory | Longitudinal timeline/curve schematic + `#FF9600` focal highlights | `3,188` chars; `0.5–1pt` + `lgDash` | Reference |
| **S61–S62** (Lung Nodule Pathway) | **Node Split / Decision Tree** | Size-threshold branching (`≤8mm` vs `>8mm`) with `#FF9600` focal nodes + callouts | `769–1,292` chars; crisp `1–1.5pt` | Reference |
| **S63** (Unmet Clinical Needs) | **Inverted Funnel + Gap Cut-Through** | Left inverted trapezoid funnel + **horizontal dashed Unmet Need band** + right borderless aligned columns + **floating-title `Key Analysis` box** | `883` chars; `0.25pt` rules + `1.5pt lgDash`; `shdw=0` | `components/s63_funnel_kit.xml` |
| **S64** (PET-CT Access Gap) | Infrastructure/access comparison | Multi-region / capacity visual exhibit + 7 domain graphics | `1,187` chars | Reference |
| **S65** (Biopsy Procedure Risks) | **Medical Procedure Breakdown** | 4 large (`~1.8"×1.5"`) anatomical procedure illustrations + right-side process/risk text | `1,118` chars; 4 procedure illustrations | Reference |
