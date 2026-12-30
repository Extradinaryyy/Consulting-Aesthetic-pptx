# Layer 5: Anti-AI-Slop Redlines & Dual-Gate QA Audit

> **Purpose:** Catch both obvious "Gamma/SaaS web-card" defaults AND subtle hidden AI fingerprints before any slide reaches the user or senior reviewers.

---

## 1. Visual Anti-AI-Slop Redlines (Hard Bans)

| AI Slop Pattern | Why Senior Reviewers Spot It Instantly | Human Consulting Alternative |
| :--- | :--- | :--- |
| **Drop-shadowed rounded white cards** (`outerShdw` on every tile) | Screams Gamma / SaaS landing page UI | Flat `rect` containers, hairline `0.5–0.75pt` borders, or borderless soft-tinted zones (`shdw=0`). |
| **Floating SaaS pill badges** (`AUXILIARY`, `POST-DIAGNOSIS`, `GOLD STANDARD`) | Web-app status chip aesthetic | Put classification cleanly in a table column, eyebrow kicker, or structured row header. |
| **Colored vertical accent bars next to text blocks** | #1 subtle fingerprint of AI-generated decks | Use clean left alignment, bold headers, and whitespace proximity instead of decorative left stripes. |
| **Short decorative horizontal rule under slide title** | Classic LLM slide-template filler | Rely on native master layout spacing and typographic scale contrast. |
| **Circular decorative icon medallions (6–10/slide)** | Visual clutter adding zero analytical signal | Use domain-accurate schematics/instruments where meaningful, or zero icons with strong diagram/table hierarchy. |
| **Rule-of-Three identical card grids** | Cookie-cutter symmetry across slides | Match topology to logic; use intentional asymmetry (2/3+1/3, swimlane, funnel, matrix). |
| **White-patch text boxes on non-white masters** (`#FFFFFF` fills over `#F7F7F7` / textured Slide Masters) | Looks like pasted white stickers / cluttered card walls | Default to `<a:noFill/>` transparent text zones separated by whitespace and `0.5pt` hairlines; key out white backgrounds on clean paper/logo screenshots. |
| **Rainbow charts / 3D charts / default gridlines / drab muddy-gray charts** | Untouched default output, perspective distortion, or unreadable low-contrast gray blobs | Flat 2D native `<c:chartSpace>` + `.xlsx` charts (pie, bar, column, line, waterfall): clear contrast using locked brand colors (e.g., brand red + navy + soft steel), zero 3D distortion, zero gridlines, direct data labels on bars/slices/curves. |

---

## 2. Copy & Prose Anti-AI-Slop Redlines

1. **No Passive Topic Titles**: Never write *"Market Overview"* or *"Cancer Diagnosis"*. Always write a declarative **Action Title** proving a commercial/clinical takeaway.
2. **Break Mechanical Parallelism**: Never write 4 identical-length bullets all starting with `Bold Two-Word Label: One generic full sentence.` Vary syntax naturally and weave bold emphasis inside real analytical phrases.
3. **Purge AI Buzzwords & Crutches**:
   - *Banned English filler*: `delve`, `seamless`, `elevate`, `unlock`, `pivotal`, `holistic`, `testament to`, `landscape of`, `serves as a key`, `it's not just X, it's Y`, excessive em-dashes (`—`).
   - *Banned Chinese AI filler*: `赋能`, `全方位`, `闭环生态` (unless literally referring to a clinical loop), `显著提升` (without data), `不可或缺的重要作用`.
4. **No Encyclopedia Neutrality**: Ground copy in the deck's **Core Story** with concrete clinical/commercial specificity (thresholds, staging, cost/access friction, guideline context) instead of generic textbook definitions.
5. **Zero Unsolicited Hedging / AI "Both-Sides" Counter-Arguments (严禁主动端水反证)**: Write **Claim + Direct Evidence**, then stop. Never reflexively tack on unrequested counterpoints or self-undermining disclaimers (e.g., adding *"however, tissue biopsy remains the gold standard and liquid biopsy is only auxiliary"* right after arguing for liquid biopsy's value, unless the user explicitly asked for a pros/cons comparison). Unsolicited counter-arguments waste space, derail focus, and dilute the slide's thesis.
6. **Presentation-Deck Speaker Stature (仅适用于演讲汇报型 PPT)**: On `Presentation-Deck` slides for professors, academic reviews, or senior executives, strip promotional 4-character slogans and marketing fluff in favor of calm, verifiable facts and tight word count.
7. **Separate Canvas from Narration**: Keep slides crisp and scannable; put background references, policy registration numbers, and detailed source citations into **Speaker Notes** (unless the pack puts short sources in the footer).

---

## 3. Mandatory Pre-Delivery Dual-Gate QA Audit (双闸门质检)

Run [validate_and_render.ps1](../scripts/validate_and_render.ps1) to export **true PowerPoint HD PNG screenshots**, inspect them visually, and verify **every checkbox** before delivering:

### Gate A — Logic, Narrative & Data Fidelity
- [ ] Does the Action Title alone convey the slide's governing conclusion and advance the deck's Core Story?
- [ ] Does the visual topology faithfully match Layer 1's logic (no parallel splits forced into vertical stacks, no non-sequential items forced into arrows)?
- [ ] Is there **exactly 1 unmistakable Hero Visual**, calibrated to the locked Deck Mode (`Presentation-Deck ≥35%` whitespace / `≤1` exhibit vs. `Read-Deck ≥20%` whitespace / structured synergy)?
- [ ] **Data & source parity check**: Are all numbers, guidelines, and medical/regulatory boundaries strictly verified (zero fabricated figures), and does **every plotted number in native charts match the embedded `.xlsx` and Speaker Notes citations 1:1**?

### Gate B — Aesthetic, Palette Unity & Anti-AI-Slop Audit
- [ ] **Engineering & tight-fit check**: `0` broken `.rels`, `0` bad `<p:pic>` references, `0` overlapping text boxes, clean outer margins (`≥0.37"`), and **zero excessive dead whitespace inside boxes/text frames** (every container sized tightly to its text with symmetrical top/bottom padding).
- [ ] **No-unsolicited-hedging & persona check**: Does every bullet stop cleanly at *Claim + Evidence* with zero unrequested AI "however/gold-standard" self-undermining caveats? (And for `Presentation-Deck`, does the tone match the onstage speaker with zero promotional slogans?)
- [ ] **Deck palette unity & master-frame compensation check (全本色盘一致性与母版色彩对冲检查)**: Do **100% of non-schematic UI elements** strictly stay inside the deck's locked `theme1.xml` / user-confirmed color palette? If the Slide Master already carries high-saturation chrome (e.g., red header/footer ribbons), is the inner canvas de-saturated (`≥90%` neutral + `≤1` red focal anchor)?
- [ ] **No-fill & border-cut test**: Are text boxes and content zones transparent (`<a:noFill/>`) by default so zero awkward white patches sit on off-white/textured masters? Could I delete 30% of remaining borders/boxes and make the slide look cleaner? (If yes, delete them before delivering!)
- [ ] **Hidden AI tell check**: Zero drop-shadowed cards, zero SaaS pills, zero decorative left vertical bars, zero robotic equal-length bullets, zero 3D charts, zero unlabelled chart clutter.
- [ ] **Functional color & peer parity check**: `85–90%` calm neutral canvas + `1` brand anchor + `≤5%` single focal accent; peer-level titles/nodes share consistent styling (no double-emphasis stacking inside a focal box, and stepped colors used *only* along a single linear row or column).
- [ ] **Visual media, anti-all-text & readability check**: Does the slide avoid the "all-text / all-table wall" trap by converting at least 1 core share breakdown, trend, comparison, mechanism, trade-off, or timeline into an appropriate chart or visual (any fitting flat 2D `<c:chartSpace>` chart such as pie/donut, line, bar/column, stacked bar, waterfall, or bubble; conceptual diagram such as funnel, decision tree, swimlane, `2×2`, or Gantt; BioRender schematic; or recommending a 2-slide split when `≥3` dense topics overload 1 page)? If using icons/logos, are they monochrome/optically balanced (never cheap circular badges)? If placing text over an image/background texture, does it use a proper directional gradient scrim or brand wash (never a flat 50% muddy overlay) with crisp legibility?
- [ ] **Anti-mechanical repetition & deck-fit check**: Zero mechanical AI template repetition across consecutive slides (no consecutive chevrons or identical 3-column card walls), while allowing clean target-firm grid reuse across parallel same-chapter slides (with varied hero visuals/charts) — dropping seamlessly into the real client deck as authentic human-consultant work.
