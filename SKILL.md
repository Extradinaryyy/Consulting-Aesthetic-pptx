---
name: Consulting-aesthetic-pptx
description: >-
  Consulting Aesthetic PPTX: a 5-layer executive PowerPoint (.pptx) architecture
  for producing top-tier human-consultant slides (McKinsey, BCG, Bain, L.E.K.,
  Goldman Sachs, Healthcare/IPO Advisory) with high aesthetic craft, strict logic-to-visual
  fidelity, and zero AI slop. Use whenever planning, creating, redesigning,
  de-AI-ifying, or auditing consulting, investment banking, strategy, or
  healthcare/IPO presentation slides.
---

# Consulting Aesthetic PPTX

A modular, palette-agnostic consulting slide engineering system built around a single thesis: **top-tier consulting slides are not decorated text boxes — they are visual logical arguments.**

This skill enforces a strict **5-Layer Pipeline** separating *thinking* from *drawing*, pairing a universal consulting core engine with pluggable firm/industry packs (`resources/packs/`).

---

## Mandatory Pre-Flight & 5-Layer Workflow (Strict One-Layer-at-a-Time Q&A Cadence)

Never jump straight from raw notes to PowerPoint XML, and **NEVER dump Layer 0, Layer 1, and Layer 2 together in one giant wall of text**. Advance **strictly one layer per turn in a concise, conversational Q&A dialogue** — ask only the current layer's question, wait for the user's reply, and only then move to the next layer (skip/bundle gates *only* if the user explicitly says *"skip questions and draw directly"*):

### Layer 0 — Pre-Flight Calibration: Deck Type & Target Style Study (Mandatory Entry Gate)
Run full calibration at the start of a **new deck or style shift**; for **subsequent slides in the same deck** after calibration is already done, **never mechanically ask for 2–3 reference slides again** — simply ask a quick one-line confirmation (*"Keep the same calibrated style & palette for this next slide?"*) and proceed directly to Layer 1:
1. **Ask & Lock Deck Type (`Presentation-Deck` vs. `Read-Deck`)**:
   Explicitly ask the user which consulting document species they are building:
   - **`Presentation-Deck`（演讲 / 路演 / 董事会 / 教授学术答辩汇报版）**: Low word count, generous whitespace (`35–45%`), 1 hero chart or insight per slide, speaker carries the detail (e.g., McKinsey/BCG/Bain roadshows, executive briefings, faculty defense decks). **Also confirm who is presenting onstage (汇报人身份)** so visual tone and copy register match the speaker's stature (e.g., mature, restrained editorial gravitas with zero promotional slogans for tenured professors or senior executives).
   - **`Read-Deck`（独立阅读型深度报告 / IPO 行研 / CDD 终稿版）**: High information density, structured `9–11pt` body, standalone comprehension without a speaker (e.g., IPO industry reports, L.E.K. commercial due diligence, full diagnostic reports).
2. **Collect & Study 2–3 Target-Style Reference Slides + Lock Allowed Palette (`先学风格、锁死色盘，再动手画`)**:
   Because different firms — and even different project templates within the same firm — use distinct theme palettes, visual densities, framing habits, and layout-reuse tolerances:
   - Ask the user to provide **2–3 existing slides** (`.pptx` pages, PDF pages, or screenshots) that represent the exact visual style they want, **and invite them to specify or confirm allowed theme/accent colors**.
   - **Mandatory Palette Extraction & Front-to-Back Color Unity**: When a target `.pptx` or `.pptx` sample is provided, **always parse `ppt/theme/theme1.xml` (`<a:clrScheme>`) and scan actual slide colors first**. **NEVER introduce an external accent color (e.g., orange `#FF9600`) that does not exist in the deck's Theme Colors or reference slides** (scientific/medical schematics retain muted natural biological colors, while all slide UI chrome, chart highlights, borders, and emphasis text must strictly stay within the locked deck palette).
   - **Study first, draw second**: Summarize the **5-Point Target Style Fingerprint** (`whitespace & density`, `locked theme & focal accent hexes`, `container/framing grammar`, `typography hierarchy`, `visual media & layout-reuse cadence`) for user confirmation before entering Layer 1.
   - *(Fallback if the user has no reference slides on hand)*: Offer to pick one of the built-in firm presets (`resources/packs/mbb-presets.md` or `resources/packs/healthcare-ipo/pack.md`) and explicitly confirm the color palette with the user before proceeding.
3. **STOP & WAIT (Layer 0 Gate)**: End your message right after asking Layer 0's concise question(s). Do **not** output Layer 1 `Slide Brief` or Layer 2 `Layout Blueprint` until Layer 0 is confirmed.

### Layer 1 — Narrative, Core Story & Text Framework (Mandatory Gate)
Read [01-layer1-slide-brief.md](./references/01-layer1-slide-brief.md) before drafting any new or redesigned slide.
1. **Anchor the Deck's Core Story & Zero Adversarial "Balance" Hedging (紧扣本页论点，严禁对抗性平衡废话)**: Identify or confirm the overarching thesis / equity story of the entire deck. Every slide must focus cleanly on proving *its own* thesis with **Claim + Direct Evidence** — **NEVER** inject unsolicited, adversarial "both-sides balance" disclaimers or self-undermining counter-arguments (e.g., when a slide is highlighting the advantages of liquid biopsy, state its strengths and evidence directly; do **not** reflexively tack on *"however, liquid biopsy cannot replace the tissue pathology gold standard"* unless the user explicitly asks for a comparison or limitation discussion).
2. **Apply the Calibrated Deck Mode & Style Fingerprint**: Enforce Layer 0's locked `Presentation-Deck` or `Read-Deck` copy density and target firm style fingerprint across every module.
3. **90 → 100 Commercial Insight Depth Lens (从“知识总结”升维到“洞见与建议”)**: On core strategic, market, and competitive slides, never stop at summarizing existing facts (`What`). Escalate to **`Why` → `So What` → `Now What`** by selectively applying **1–2 relevant real-world lenses** (never force-fit onto pure background slides): *Policy & Payment/Reimbursement*, *Real-World Workflow & Customer/Patient Adoption*, *Macroeconomic & Capital Markets Valuation Logic*, and *Actionable Strategic Advice* — proactively raising 1–2 sharp insight questions to blend the user's firsthand expert/market judgment with verified public data.
4. **Multi-Slide Storyboard Gate (仅当一次要求做 ≥3 页时触发)**: When asked to create an entire chapter or multi-slide deck (`≥3` slides), **first output a 1-table Ghost Deck Storyboard** (listing each slide's sequential Action Title so reading the titles top-to-bottom forms one airtight Pyramid Principle argument) and confirm the chapter arc before drafting individual slides. *(Skip completely for 1–2 slide requests.)*
5. **User-First Text Framework Gate (先收框架，未备则提供两档确认)**:
   - **If the user already has a prepared text framework / outline**: Invite them to share it first; adopt their structure directly, tightening prose, checking logic/evidence rigor, and confirming any refinements.
   - **If the user has NOT prepared a framework**: Output a text-first **`Slide Brief`** in two tiers for user confirmation BEFORE drawing:
     - **Deep Brief (深度构思版)** for core/complex/new slides: Core Story link, evidence & granularity audit (never fabricate data — flag 2–3 authoritative data anchors for user confirmation before searching), 1-sentence Action Title + 3-tier emphasis weights, explicit reasoning chain & logical topology, anticipated reviewer challenges, and de-AI'd on-slide text skeleton.
     - **Quick Brief (精简框架版)** for routine slides or clear drafts (≤10 lines): Core Story link, Action Title, focal point + logical topology, and tightened text skeleton.
6. **STOP & WAIT (Layer 1 Gate)**: Ask first if the user has their own text framework; once presented or drafted, wait for user confirmation on Layer 1's text framework BEFORE presenting Layer 2's visual layout blueprint or writing code.

### Layer 2 — Visual Architecture, Media Routing & Wireframe Planning
Read [02-logic-to-visual-taxonomy.md](./references/02-logic-to-visual-taxonomy.md) and [06-visual-media-and-composition.md](./references/06-visual-media-and-composition.md) to route Layer 1's exact logical topology and select the optimal visual medium.
1. **Logic-to-Visual Fidelity**: Map the slide's true relationship (Zelazny's 5 Quantitative Comparisons + 15 Conceptual/Healthcare Consulting Archetypes) to a matching visual structure. **Hard rule**: Never force a parallel split into a vertical funnel or a sequential process into a radial loop for "aesthetics."
2. **Visual Storytelling First — Anti-All-Text Inertia & Proactive Slide-Split Rule (严禁全页纯文字表格惯性 + 不限图型按需选图 + 超载主动拆页)**:
   - **Never default to an "all-text / all-table" slide out of habit** — even on qualitative strategy, regulatory, or early-stage planning topics! Before finalizing Layer 2, actively check: *"Is there at least 1 true visual or chart on this slide?"*
   - **Open-Ended Chart & Visual Repertoire (按逻辑自由匹配最合适的图表/图形，绝不局限于某几种固定图型)**: Never restrict visuals to a narrow shortlist. Freely select **whichever native chart or visual medium best expresses the underlying data or logic** — including **any native 2D `<c:chartSpace>` data chart** (flat **2D pie / donut charts** for share/mix breakdowns, **column / bar charts**, **line / trend charts**, **stacked bars**, **waterfall bridges**, **scatter / bubble charts**, **histograms**), **strategic & process diagrams** (`2×2` matrices, funnels, decision trees, swimlanes, visual Gantt timelines, value chains, driver trees, optical logo maps), **BioRender-grade scientific/product schematics**, or **editorial imagery with gradient scrims** (*illustrative examples, never a rigid closed list; only 3D-distorted charts and decorative filler are banned*).
   - **Proactive Multi-Slide Split Warning (`≥3` dense modules crammed into 1 slide)**: When a single-slide request packs `≥3` major analytical topics such that fitting them on 1 page would squeeze out every chart/graphic and force a 4,000-character wall of tables, **proactively advise the user in Layer 1/2** either to **(a) trim 30% of copy to make room for an appropriate chart/visual**, or **(b) split into 2 breathable visual-driven slides**.
3. **One Hero Visual + Borderless Space**: Designate **exactly 1 primary visual anchor** per slide (any fitting native data chart, conceptual diagram, schematic, or clean visual exhibit). Let supporting copy breathe without boxing every paragraph.
4. **Output a 5-Line Layout Blueprint & Confirm (Layer 2 Gate)**: State the selected archetype, Hero Visual & visual medium (native vector / data chart / BioRender schematic / editorial photo+scrim), spatial split ratio (prefer intentional asymmetry like 2/3+1/3 or 60/40 over rigid symmetry), framing strategy, and why it faithfully preserves Layer 1's logic — then wait for quick user sign-off before building XML in Layer 4.

### Layer 3 — Palette-Agnostic Core Grammar × Pluggable Domain Packs
Read [03-visual-aesthetic-and-color.md](./references/03-visual-aesthetic-and-color.md) and activate the appropriate style/domain pack:
- **Auto-Inherit First**: When editing an existing `.pptx`, inspect and inherit its native Slide Master, fonts, safe zones, and brand colors automatically.
- **Built-in Style Presets**: See [mbb-presets.md](./resources/packs/mbb-presets.md) for McKinsey, BCG, Bain ("One Red Rule"), PwC/Strategy&, and Goldman Sachs semantic color tokens.
- **Healthcare & IPO Pack**: See [healthcare-ipo/pack.md](./resources/packs/healthcare-ipo/pack.md) for healthcare/biotech Read-Deck standards, medical regulatory guardrails, and BioRender-grade natural-palette schematic rules.
- **Functional Color & Master-Frame Compensation Principle**: Never hard-ban red or hard-lock blue globally. Treat color strictly as analytical signal: `85–90%` neutral canvas + `1` brand anchor + `1` semantic focal accent governed by the **Single Focal Rule**. When a user/institutional Slide Master *already* carries high-saturation brand chrome (e.g., red header tabs, skyline logos, or bottom ribbons), actively de-saturate the inner canvas (`≥90%` open neutral canvas + dark charcoal ink, zero pink/blue tinted container blocks or mid-title color splicing), reserving brand red strictly for `≤1` focal anchor per slide.
- **No-Fill Transparency Default (默认无填充透明排版优先)**: Default text boxes and content groups to **no fill (`<a:noFill/>`)** separated by whitespace and `0.5pt` hairlines rather than slapping `#FFFFFF` white or gray rectangular patches onto non-white/textured Slide Masters (`~#F7F7F7`). For screenshots or paper mastheads on white backgrounds, remove/key out the white background for seamless blending whenever clean.

### Layer 4 — Native Editable PPTX Engineering (Cross-Platform)
Build 100% native editable OpenXML `.pptx` (native shapes, native `<a:tbl>` tables, native `<c:chartSpace>` data charts with embedded `.xlsx` workbooks, reused native `<a:custGeom>` vectors, high-resolution schematics, and Speaker Notes for citations):
- **Blank-Canvas Seed Template**: When creating a brand-new `.pptx` from scratch with no user-supplied deck, start from [resources/templates/clean_16x9_base.pptx](./resources/templates/clean_16x9_base.pptx) (`13.333" × 7.500"` 16:9) and inject the locked `theme1.xml` palette before populating slides.
- **Native Data Chart Standard**: Whenever real verified quantitative data exists, default to **native editable `<c:chartSpace>` charts backed by an embedded `.xlsx` workbook** (double-click editable in PowerPoint). Strictly **ban 3D pie and 3D bar/column charts**; remove background gridlines; place direct data labels on bars/slices/points. Do **not** over-mute charts into dull muddy gray-blues in the name of "restraint" — use high-contrast locked brand colors (e.g., brand red + academic navy + soft complementary steel) to separate key slices/series cleanly (for simple share breakdowns, a crisp flat **2D pie chart** is often clearer than a hollow donut).
- **Cross-Platform Build Scripts**: Use PowerShell (`.ps1`) on Windows or Python 3 (`zipfile` + `xml.etree.ElementTree`) on macOS/Linux/Windows.
- Pack ZIP archives strictly with forward slashes (`$entryName -replace '\\', '/'`); never use `ZipFile::CreateFromDirectory`.
- Include `<p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody>` on every `<p:sp>`.
- Inspect existing `slideN.xml.rels` before assigning image/chart `rId`s (allocate non-colliding `rId10+` to avoid `notesSlide`/`comments`/`tags` collisions).
- Never overwrite master client reference decks unless explicitly instructed; if a target `.pptx` is locked in PowerPoint, write cleanly to a `_updated.pptx` fallback and inform the user.

### Layer 5 — Dual-Gate QA & Continuous Evolution
Read [04-anti-ai-slop-gate.md](./references/04-anti-ai-slop-gate.md) and run the verification script before delivering:
1. **Run Cross-Platform Engineering & Visual Render Check**:
   - **Windows**: Execute [scripts/validate_and_render.ps1](./scripts/validate_and_render.ps1) (`-Slides "1,2"` using true presentation page order) to verify `0` broken relationships, `0` bad `<p:pic>` references, integer font discipline, and `0` outer shadows, and export **true 1920×1080 PowerPoint HD PNG screenshots** via local `POWERPNT.EXE` (or automatic GDI+ fallback).
   - **macOS / Linux / Cross-Platform**: Execute `python3 scripts/validate_deck.py <deck.pptx> --slides 1,2 --render` ([scripts/validate_deck.py](./scripts/validate_deck.py)), which validates all OpenXML integrity metrics, prints `theme1.xml` colors, and renders HD PNGs via LibreOffice + `pdftoppm` when installed.
2. **Inspect Real Rendered Screenshots**: Open the exported PNGs and run the **Dual-Gate QA Audit (双闸门质检)**:
   - *Gate A (Logic & Data Fidelity)*: Does the geometry accurately reflect parallel/sequential/converging/causal logic? Is the Hero Visual the actual #1 focus? Do all chart numbers match verified Speaker Notes / data sources 1:1?
   - *Gate B (Aesthetic, Palette Unity & Anti-AI-Slop Radar)*: 100% locked deck palette compliance (zero out-of-theme color injection), zero hidden AI tells (colored vertical accent bars, title underlines, drop-shadowed SaaS cards, pill badges, equal-length robotic bullets, 3D charts, unlabelled chart clutter).
3. **Comment-Driven Iteration Loop (PowerPoint 批注直改闭环)**: When the user adds native PowerPoint comments (`ppt/comments/modernComment_*.xml` or classic `comment*.xml`) directly inside the delivered `.pptx`, automatically extract every comment along with its exact target slide & shape ID (`sldId` + shape `id`), apply surgical targeted edits, and re-run Dual-Gate QA.
4. **Library Evolution**: Whenever the user provides new gold-standard reference slides or senior review feedback, follow [05-library-ingestion-workflow.md](./references/05-library-ingestion-workflow.md) and [extract_vector_components.ps1](./scripts/extract_vector_components.ps1) to ingest reusable patterns directly into `resources/packs/`.
