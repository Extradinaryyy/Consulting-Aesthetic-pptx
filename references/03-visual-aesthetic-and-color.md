# Layer 3: Cross-Firm Visual Grammar & Semantic Color System

> **Core Insight:** Across McKinsey, BCG, Bain, PwC/Strategy&, Deloitte, EY-Parthenon, L.E.K., and Goldman Sachs, surface brand colors differ radically (navy, forest green, crimson red, burnt orange, yellow), yet the underlying visual physics are identical.

---

## 1. Semantic Color Architecture & Deck-Wide Palette Lock (Palette-Agnostic)

Never hard-code a single firm's color (such as "always blue", "always orange", or "never red") into universal slide logic. Map every visual element to **4 semantic color slots** populated **first from the target `.pptx`'s actual `ppt/theme/theme1.xml` (`<a:clrScheme>`) and 2–3 user reference slides** (or from user-specified colors / confirmed pack tokens when building from scratch):

> **Hard Rule — Front-to-Back Deck Color Unity (全本色系前后一致铁律):**
> Before choosing any highlight or border color on an existing deck or user-supplied template, **always inspect `ppt/theme/theme1.xml` and the existing reference slides**. **NEVER introduce an out-of-theme accent color** (for example, never inject `#FF9600` orange into a deck whose Theme Colors are exclusively Navy / Royal Blue / Azure / Crimson Red) unless the user explicitly asks for it. When multiple theme accents exist in `theme1.xml`, ask the user which optional accent color they want locked for `Focal Accent`. *(Scientific/medical BioRender schematics remain governed by the muted journal-grade natural biological palette, while all slide chrome, chart series, borders, and emphasis text must strictly obey the locked deck palette.)*

| Semantic Slot | Canvas Share | Functional Purpose | Examples Across Top Firms |
| :--- | :---: | :--- | :--- |
| **`Neutral Canvas`** | **80–90%** | White background, charcoal body text, muted secondary text, hairline rules (`0.25–0.75pt`) | `#FFFFFF`, `#262626`, `#595959`, `#D9D9D9` |
| **`Primary Brand`** | **8–15%** | Structural skeleton: header bars, active axes, primary anchors, bold emphasis | McKinsey Navy, BCG `#034641`, Bain Charcoal `#191919`, IB Navy `#002D56` |
| **`Soft Tint`** | **3–8%** | Borderless grouping zones, subtle focal table rows, light diagram fills | 3–8% brand tint (e.g., `#EDF5FC`, `#F7F9FB`, `#F2F4F3`) |
| **`Focal Accent`** | **≤5%** | **Single Focal Rule**: highlights *only* the slide's #1 bottleneck, unmet need, negative variance, or pivotal metric | **Bain Red `#CC0000`**, PwC Burnt Orange `#D04A02`, McKinsey Bright Blue `#00A9F4`, Deloitte `#86BC25` |

### Rules for Using High-Contrast Accents, Master-Frame Compensation & Gradients
- **Master-Frame Color Compensation Rule (母版高饱和主题色对冲原则)**: When an institutional or corporate Slide Master *already* carries high-saturation brand chrome (e.g., a university red header tab, skyline logo, and full-width bottom red ribbon), **deliberately de-saturate the inner slide canvas**. Strip out pink/light-blue tinted boxes, red dashed frames, solid slogan banners, and mid-title color splicing; keep `≥90%` of the inner canvas in clean neutral background + deep charcoal typography (`#1D2129`), and reserve the high-saturation brand color strictly for **`≤1` focal anchor per slide** so the true focal point stands out cleanly.
- **Red is a precision scalpel, not banned and not decoration**: Following Bain's *"One Red Rule"* and universal financial semantics, red (`#CC0000` / `#C8161E`) is highly effective for negative variances, critical clinical drop-offs, warning flags, or a single focal metric — **never** scatter red across 6 boxes or use it as generic section styling unless the firm pack explicitly uses red as its brand accent.
- **Vibrant, Legible Native Data Chart Colors (图表配色清晰生动，忌死气沉沉)**: Do **not** over-mute native data charts into drab, low-contrast gray-blue monoliths in the name of "restraint." Charts and photos are where controlled color earns its keep: use high-contrast locked brand colors (e.g., brand red + deep academic blue + soft complementary steel/gray) to distinguish slices and series clearly, keeping flat 2D pie charts as a crisp first-class option alongside bar/line/donut charts whenever share breakdowns are simple and direct.
- **Refined Dual-Brand Linear Gradients on Directional Progression Axes (递进轴克制渐变色)**: Along a single linear progression axis (such as a horizontal `01 → 04` growth timeline or vertical `1 → 3` escalation ladder), a **smooth linear gradient transitioning between two locked brand colors** (e.g., Academic Navy `#1F4D78` → Brand Red `#C8161E`) is encouraged to convey momentum with executive polish. For multi-column converging or branching layouts, keep peer styling uniform.
- **Peer Visual Parity (同级同构原则)**: Titles, headers, table rows, and content nodes at the **same logical tier** must share identical visual styling (same title treatment, bold color, fill logic, and typography). Never give two peer nodes plain unboxed titles (`01`, `02`) while slapping a heavy solid header block onto a third peer node (`03`); and **in objective comparison or competitive landscape tables, keep bold emphasis color uniform across all peer rows within the same column** — never arbitrarily color 2–3 peer competitors in a brighter accent blue while leaving peer rows in dark navy (highlight a specific row *only* when isolating the client's own product or a single explicit target benchmark).

---

## 2. Borderless Architecture, Deck-Mode Whitespace & Line-Weight Discipline

Amateur and AI slides cage every paragraph inside a bordered box. Elite human slides rely on **invisible alignment grids + proximity whitespace**, calibrated to the locked Deck Mode:
- **`Presentation-Deck` Whitespace & Framing**: Keep **≥35% open whitespace**; avoid bordered cards almost completely; pair `1` commanding exhibit/chart with crisp unboxed callouts.
- **`Read-Deck` Whitespace & Framing**: Keep **≥20% breathing whitespace**; rely on borderless tables, thin horizontal hairlines, and at most subtle `3–5%` soft-tint grouping bands (never heavy boxed walls).

- **No-Fill Transparency Default (默认无填充透明排版，杜绝“白胶布”贴片感)**: Always check the Slide Master's true background color (`slideMaster1.xml` `<p:bg>`). Many corporate and university masters use a subtle off-white / warm-gray canvas (`~#F7F7F7`) or faint watermark rather than `#FFFFFF`. **Default all text boxes, tables, and content zones to `<a:noFill/>` (transparent)** — separated cleanly by proximity whitespace and `0.5pt` horizontal/vertical hairlines — instead of filling every box with `#FFFFFF` white or gray patches. Likewise, key out white backgrounds on embedded paper mastheads/screenshots whenever clean so exhibits float seamlessly on the master canvas.
- **Zero vertical gridlines in tables**: Omit all vertical lines (or use ultra-faint `#E5E7EB` only when columns risk visual bleeding). Use `0.5pt` light-gray horizontal rules between rows and `1.0–1.5pt` rules only under headers and at table footers.
- **Unboxed text zones**: When paired with a strong Hero Visual (like a central pinwheel, funnel, or 2/3 exhibit), strip all boxes around explanatory text — let crisp alignment, bold lead-in headers, and horizontal whitespace do the work.
- **Line-weight hierarchy** (verified from authentic consulting decks):
  - `0.25pt – 0.75pt`: structural dividers, hairline borders, table rows.
  - `1.0pt – 1.5pt`: primary process arrows, key analysis box outlines, focal dashed callouts (`lgDash`).
  - `≥2.0pt`: reserved strictly for dominant clinical/business flow vectors.

---

## 3. Typography & Alignment Rigor

- **Clean Sans-Serif (or Editorial Serif+Sans)**: Inherit the target deck's master fonts automatically (e.g., `Georgia`/`Arial` for McKinsey; `Helvetica Neue`/`Arial` for BCG/Goldman; `Poppins` + `Source Han Sans` for modern bilingual decks). Never introduce unapproved decorative fonts.
- **Strict Integer Point Sizes**: Use clean integer point sizes (no awkward `.5pt` drift when avoidable):
  - *Action Title*: `16–22pt` Bold (max 2 lines; full declarative sentence).
  - *Section / Table Headers*: `11–12pt` Bold.
  - *Body Copy*: `10pt` (`Read-Deck` dense tables/captions `9pt`; never `<8pt`).
  - *Footnotes / Sources*: `8–9pt` muted gray (or cleanly stored in Speaker Notes when specified by pack).
- **Stage / Zone Header Alignment (顶部阶段/区域总标对齐)**: Top-level stage or zone eyebrow headers spanning distinct horizontal columns with underline rules (e.g., `1. ...` / `2. ...` / `3. ...`) should be **uniformly center-aligned (`ctr`)** across all peer zones for visual balance.
- **Column Header vs. Section Banner Alignment (真列头 vs 分组横幅对齐区分)**:
  - *True Column Headers*: Must align **pixel-exact (`x + marL`)** with the left edge of each corresponding column beneath them.
  - *Section Banners (Group Title + 1-line description, NOT column headers)*: Format as a **single continuous line** (`Group Title  |  Concise pathway description`) left-aligned with Column 1's exact left margin (`x + marL`). Never align a banner's subtitle onto Column 2's vertical axis, as doing so tricks readers into misreading it as a Column 2 header.
- **Table Alignment**: Left-align text columns, **right-align numeric columns** (decimals stack cleanly), center-align codes/Harvey Balls/status marks.
- **Content Control & Container Tight-Fit Law (内容控制与容器紧贴原则)**:
  - If copy overflows margins (`<0.37"` outer margin), **cut words or split into two slides** — never cram text to the canvas edge or shrink body copy below readable limits.
  - Conversely, **never leave excessive dead whitespace inside a box or text frame** (especially empty bottom tails inside bordered cards or callout boxes). Size every container tightly to its actual text height and **keep top and bottom vertical padding symmetrical/equal (上下留白一致)** using `anchor="ctr"` and matching `tIns`/`bIns`, aligning each container's vertical center precisely with incoming/outgoing connectors.
- **Direct Chart Labeling**: Put values and series names directly on bars/lines; eliminate redundant bottom legends and background gridlines.
