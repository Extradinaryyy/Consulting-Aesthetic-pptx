# Domain Pack: Healthcare, Life Sciences & IPO Industry Reports (`healthcare-ipo`)

Activate this pack when creating or editing healthcare, biopharma, IVD, medical imaging, medtech, or IPO/commercial due diligence (CDD) industry report decks.

---

## 1. Healthcare & IPO Read-Deck Standards (`13.333" × 7.500"` Widescreen 16:9)

- **Default Deck Mode**: `Read-Deck` (independent reading without a speaker; high clinical/commercial granularity).
- **Fonts**: Always inherit the target `.pptx` Slide Master's native Latin + CJK font pairing automatically (e.g., `Arial` / `Poppins` / `Helvetica Neue` + `Source Han Sans` / `Microsoft YaHei`). Never introduce unapproved decorative fonts.
- **Native Placeholders**: Inherit `<p:ph type="ctrTitle"/>` and `<p:ph type="body" idx="1"/>` verbatim from the slide layout (`<p:spPr/>`). Keep Action Titles to 1 concise line when using native placeholders; reserve clean top breathing room before main content begins.
- **Horizontal Safe Zone**: Maintain balanced outer margins (`≥0.37"` left/right) and stop cleanly above the deck footer.
- **Strict Integer Font Sizes**: `11pt` section/table headers, `10pt` primary body, `9pt` minimum for sub-labels/compact tables (avoid `.5pt` drift).
- **Semantic Color Mapping (Always Inspect `ppt/theme/theme1.xml` First!)**:
  - **CRITICAL**: Always parse `ppt/theme/theme1.xml` (`<a:clrScheme>`) and scan user-provided reference slides first. Confirm allowed primary and focal accent colors with the user, and **never** inject an out-of-theme accent color that does not exist in the target deck.
  - `Neutral Canvas`: `#FFFFFF`, Primary text `#262626` / `#323232`, Muted `#595959`, Hairlines `#D9D9D9` (`0.25–0.75pt`).
  - `Primary Brand`: Inherit the deck's primary brand dark anchor (e.g., Deep Navy) and muted secondary shades.
  - `Soft Tint`: `3–8%` soft neutral/brand tint for borderless grouping zones and alternating table rows.
  - `Focal Accent` *(Single Focal Rule — ≤5% canvas)*: Strictly locked to the active deck's Theme Colors or user-confirmed accent.
- **Sources & Citations**: Store full clinical guideline editions, peer-reviewed DOIs/PMIDs, and regulatory registration numbers cleanly in **Speaker Notes** (`notesSlide*.xml`) unless the target deck explicitly uses on-slide bottom footers.

---

## 2. Healthcare & Regulatory Compliance Guardrails

1. **No False Overclaims — AND Zero Unsolicited Adversarial "Balance" Disclaimers (不夸大造假，更严禁主动写对抗性平衡拆台话术)**:
   - Do not fabricate false claims (e.g., do not falsely write *"liquid biopsy replaces tissue histopathology"*).
   - **CRITICAL ANTI-HEDGING RULE**: Refraining from overclaiming does **NOT** mean adding unsolicited defensive caveats! When a slide's purpose is to highlight the clinical/commercial advantages of a modality (e.g., liquid biopsy / CTC / urine assay), **focus 100% on its strengths, positioning, and supporting evidence — do NOT reflexively drag in *"however, tissue biopsy remains the gold standard and liquid biopsy cannot replace it"*** unless the user explicitly asks for a head-to-head comparison or limitations section. Avoid adversarial, self-undermining "both-sides" phrasing.
2. **AI-Assisted Framing**: Always frame AI medical imaging as *AI-assisted triage, lesion detection, workflow efficiency, or decision support* — never as autonomous clinical diagnosis.
3. **Evidence Rigor**: Distinguish *retrospective case-control performance* from *prospective real-world screening utility*; cite authoritative guideline years (e.g., NCCN, EAU, CSCO, NHC) accurately and never fabricate clinical statistics.

---

## 3. Domain Schematic Rules (BioRender-Grade Medical Illustrations)

When explaining biological/molecular mechanisms (serum markers, ctDNA, DNA methylation, miRNA, FISH) or clinical procedures (endoscopy, CT AI contouring, biopsy modalities):
- Prefer a **bespoke, publication-grade flat-vector medical schematic** (`16:9` or tailored aspect ratio, pure `#FFFFFF` background, **zero embedded text or watermarks**) over generic abstract icons.
- **Natural Journal-Grade Palette (Do Not Force Monochrome Corporate Blue)**: Slide typography, tables, and structural chrome already carry the deck's brand palette; therefore, medical schematics should use **low-saturation, Nature/BioRender-style natural biological tones** (soft peach/sand epithelium, muted terracotta muscle, dusty plum/teal tumor cells, muted crimson vessels, sage/amber biomarkers) to authentically convey biological meaning while avoiding garish neon colors.
- Convert generated images to standard `.png` before embedding into `ppt/media/` and allocate non-colliding `rId10+` IDs.
