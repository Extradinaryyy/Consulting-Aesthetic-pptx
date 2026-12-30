# Layer 0 & Layer 1: Pre-Flight Calibration, Narrative & Text-First Slide Brief

> **Core Principle:** 80% of what separates a senior human consultant's slide from AI slop happens *before* a single box or shape is drawn. Never jump from raw notes to PPTX code, and **never dump Layer 0, Layer 1, and Layer 2 into a single message** — progress **one layer at a time via short, conversational Q&A**, waiting for user confirmation at each gate before moving to the next layer.

---

## 0. Mandatory Pre-Flight Calibration Gate (启动前两步校准)

Run full calibration at the start of a **new deck or client style switch**. **For subsequent slides in the same `.pptx` once the user has already provided 2–3 reference slides and locked the style, do NOT mechanically ask for reference slides again** — simply ask a brief confirmation (*"Continue with the same style & palette?"*) and move straight to Layer 1.

1. **Step 1 — Ask & Lock Deck Type (`Presentation-Deck` vs. `Read-Deck`)**:
   - Ask the user upfront whether this deck is a **`Presentation-Deck`** (live executive pitch / roadshow) or a **`Read-Deck`** (standalone IPO industry report / CDD final deliverable).
2. **Step 2 — Collect & Study 2–3 Target-Style Reference Slides & Lock Palette (`先看样例学风格、严格锁定全本统一色盘`)**:
   - Different firms — and different project templates within the same firm — have distinct aesthetics and theme color schemes.
   - Prompt the user to share **2–3 already-finished slides** (`.pptx` pages, PDF pages, or screenshots) matching their target style, **and ask them to confirm or provide optional/allowed accent colors**.
   - **Strict Deck-Wide Palette Unity (严禁跨色系混入外部强调色)**:
     - Always inspect `ppt/theme/theme1.xml` (`<a:clrScheme>`) and existing slide `<a:srgbClr>` tokens whenever a `.pptx` is provided.
     - **Never inject a pack's default accent color (e.g., `#FF9600` orange) if that color never appears in the deck's Theme Colors or reference slides.** Front-to-back color unity across the deck strictly overrides any built-in pack preset.
     - Present the detected Theme Colors (`Primary Brand`, `Secondary Shades`, and candidate `Focal Accent` options from the theme) and confirm with the user which focal accent color to lock before drawing.
   - Extract and confirm the **5-Point Target Style Fingerprint**:
     1. *Whitespace & Copy Density* (target chars/slide & breathing room)
     2. *Locked Theme & Focal Accent Hexes* (strictly verified from `theme1.xml` / reference slides / user input)
     3. *Framing & Divider Grammar* (borderless hairlines vs. soft tinted panels vs. structured tables)
     4. *Typography Hierarchy* (font family, Action Title treatment, body pt sizes)
     5. *Visual Media & Layout-Reuse Cadence* (how diagrams/charts/tables recur across consecutive slides)
   - If the user has no reference slides available, confirm a built-in firm preset (`mbb-presets.md` or `healthcare-ipo/pack.md`) **and its exact color palette** before proceeding.
3. **Layer 0 Q&A Stop**: Stop right here and wait for the user's short answer before entering Layer 1.

---

## 1. Deck-Level Core Story Anchor & Multi-Slide Storyboard (全本故事线与多页故事板)

A real consulting slide never exists as an isolated Wikipedia article. It serves a deck-wide commercial or strategic argument.

- **First slide in a project**: Ask for or extract the **Core Story / Equity Story** (e.g., *"Demonstrate the diagnostic stratification gap between imaging screening and invasive biopsy to establish clinical demand for noninvasive blood assays + AI-assisted CT"*).
- **Multi-Slide Storyboard Gate (`≥3` slides requested at once)**: Whenever the user asks to build an entire chapter or multi-slide deck (`≥3` slides), **first align a 1-table Ghost Deck Storyboard** (`Slide # | Declarative Action Title | Primary Visual Archetype | Role in Story`) so reading the Action Titles top-to-bottom reads as one complete Pyramid Principle argument — confirm before drafting individual slides. *(Skip completely for 1–2 slide requests.)*
- **Every subsequent slide**: Explicitly check how this slide **receives** the prior slide's conclusion and **sets up** the next slide.
- **Objectivity & Rigor**: Anchoring to the Core Story does *not* mean hype or bias. It means allocating focus, evidence granularity, and framing toward what matters most to the decision-maker while strictly honoring clinical/regulatory boundaries.

---

## 2. Choose Deck Mode (Read-Deck vs. Presentation-Deck)

| Mode | Typical Use Cases | Copy Density | Typography | Visual Balance |
| :--- | :--- | :--- | :--- | :--- |
| **`Read-Deck`** | IPO industry reports, CDD, IB memos, L.E.K./Goldman/strategy deliverables | High (`800–3,000` chars/slide); standalone comprehension without a speaker | Tight hierarchy (`16–20pt` title, `11pt` subheads, `9–10pt` body, `7–9pt` footnotes) | Dense analytical exhibit + structured takeaways/tables |
| **`Presentation-Deck`** | Executive pitches, board meetings, faculty/professor defenses, BCG/Bain live steering committees | Low-to-medium (`250–650` chars/slide); 10-second scan; strict speaker-persona tone | High contrast (`18–24pt` title, `11–13pt` headers, `10–12pt` bullets) | Massive whitespace + single bold visual/metric callout |

> **Speaker Persona & Anti-Slogan Rule (`Presentation-Deck` Only — 仅适用于演讲汇报型 PPT):**
> When building a **`Presentation-Deck`**, confirm **who is presenting onstage** (e.g., tenured professor / academician defense, C-suite board briefing, clinical KOL, startup pitch) and match the slide's visual restraint and copy tone to their stature. For professors, academic reviews, and senior executive briefings, **strictly eliminate poster-style 4-character promotional slogans, loud solid-navy/bright-yellow banners, and marketing badges** — let verified facts, concise data, and dignified editorial typography speak, while tightly capping per-slide word count. *(This persona/brevity constraint applies specifically to `Presentation-Deck`, not to dense standalone `Read-Deck` reports.)*

---

## 3. Evidence & Granularity Policy (Zero Fabrication)

AI prose sounds like a generic textbook because it lacks **domain granularity** (specific thresholds like `>8mm`, guideline years, complication ranges, reimbursement tiers, or staging criteria).

When raw user notes are thin or overly general:
1. **Never fabricate numbers, percentages, or citations.**
2. First draft crisp, non-robotic business copy using verified facts from the user's brief.
3. Proactively list **2–3 specific, high-leverage evidence anchors** that would elevate the slide (e.g., *"Add NHC 2024 high-risk age threshold (45–74)"* or *"Verify CT-guided lung biopsy pneumothorax rate from recent meta-analysis"*).
### Claim + Evidence Discipline — Zero Adversarial / "Both-Sides Balance" Hedging (观点 + 证据即收口，严禁对抗性平衡话术)
- **State the claim, give the direct evidence, and STOP**: Real human consulting/academic copy advances a clear thesis with concrete proof (e.g., *"Liquid biopsy offers major advantages in noninvasive dynamic monitoring and early auxiliary screening [supported by Trial/Paper X]"*) and stops there.
- **Strictly ban unsolicited adversarial/balancing counterpoints**: Unless the user explicitly asks for a pros/cons comparison or risk disclosure, **NEVER reflexively append AI "both-sides balance" disclaimers or self-undermining caveats** (such as dragging in *"...however, liquid biopsy cannot replace the tissue biopsy gold standard"* on a slide whose sole goal is to highlight liquid biopsy's strengths, when tissue biopsy was never meant to be mentioned). Adversarial balancing wastes precious word budget, introduces off-topic distractions, and actively undermines the slide's thesis.

---

## 3.5 The 90 → 100 Commercial Insight Depth Lens (从“知识展示”跨越到“深度洞见与建议”)

A 90-point slide organizes existing knowledge cleanly and looks executive. A **100-point consulting slide** goes beyond *What* (summarizing known facts) to deliver **`Why` (root commercial mechanism) → `So What` (strategic implication) → `Now What` (actionable advice)**.

On core industry, market, competitive, or recommendation slides (skip on pure factual definitions; **never force-fit every lens onto every slide**), selectively activate **1–2 of the 4 Real-World Commercial Lenses**:

| Commercial Lens | Key Questions to Penetrate Real-World Friction | Insight-Driven Visual Opportunity |
| :--- | :--- | :--- |
| **1. Policy, Regulation & Payment** | How do reimbursement coverage, DRG/DIP cost control, centralized procurement, pricing codes, or regulatory approval thresholds reshape the real commercial ceiling? | Payer-mix breakdown, pricing/reimbursement waterfall, policy-to-adoption timeline |
| **2. Real-World Adoption & Workflow** | Beyond idealized clinical/lab specs, what drives real-world hospital/channel adoption, clinician prescribing incentives, and actual patient/customer acceptance & compliance? | Real-world drop-off funnel, adoption-barrier matrix, stakeholder incentive map |
| **3. Macro & Capital Markets Context** | How do macroeconomic cycles, payer/consumer budgets, or public-market valuation shifts (e.g., investors pivoting from "approval milestones" to "commercial ramp & cash-flow inflection") alter competitive priorities? | Valuation-multiple vs. penetration scatter, funding/cycle trendline |
| **4. Actionable Strategic Advice** | Given the above reality, what concrete strategic choice should the client or investor make (indication focus, pricing tier, channel/platform leverage, M&A/partnership)? | Strategic prioritization 2×2, phased go-to-market roadmap, risk-return matrix |

> **Human-AI Co-Insight Prompt**: While public policy, filings, and literature can be verified directly, the sharpest commercial edge often sits in the user's firsthand expert interviews (KOL calls, channel checks, real hospital economics). In Deep Briefs, proactively propose **1–2 targeted "90→100 Insight Questions"** so the user can inject proprietary judgment before drawing.

---

## 4. User-First Text Framework & Two-Tier `Slide Brief`

Before drafting from scratch, **ask in a short conversational turn whether the user already has a prepared text framework / outline** (do not dump a full Brief + Layout Blueprint unprompted in the same turn as Layer 0):
- **Path 1 — User Provides a Text Framework**: Adopt the user's structure directly, check logical/clinical rigor, de-AI-ify any stiff phrasing, flag optional verified data anchors if helpful, and confirm any minor structural adjustments before moving to Layer 2.
- **Path 2 — User Has No Prepared Framework**: Output ONLY Layer 1's text-first **`Slide Brief`** (Deep or Quick) and wait for confirmation before moving to Layer 2's visual layout blueprint.

### Tier A — Deep Brief (深度构思版)
*Use for complex logic pages, key thesis slides, new drafts, or major redesigns.*

```markdown
### Slide Brief (Deep) — [Slide Topic]
1. **Core Story & Context**: How this slide advances the deck's core story; bridges from [Prior Slide] → [Next Slide].
2. **Action Title (1 Sentence)**: Declarative takeaway stating the conclusion/implication (never a passive topic label).
3. **Emphasis Hierarchy (打破全页平权)**:
   - *Primary Focus (60% attention)*: The single insight/gap/decision the reader must remember.
   - *Secondary Support (30%)*: Key branches, proofs, or modalities.
   - *Context / Boundary (10%)*: Scope limits, clinical caveats (deliberately muted).
4. **Reasoning Chain & True Logical Topology**:
   - `[Start/Premise] → [Mechanism / Convergence / Split] → [Outcome / Implication]`
   - *Topology Tag*: e.g., `Node Split / Decision Tree` (explicitly note forbidden distortions).
5. **Granularity & Reviewer Challenge Check**:
   - *Optional Data Anchors to Verify*: 2–3 concrete facts/thresholds (awaiting user sign-off).
   - *Likely Senior Reviewer Pushback*: 1 anticipated critique & how the copy preempts it.
6. **De-AI'd Text Skeleton**: Exact modular copy ready for Layer 2 layout mapping.
```

### Tier B — Quick Brief (精简框架版)
*Use for routine slides, clean drafts, or straightforward updates (keep ≤10 lines).*

```markdown
### Slide Brief (Quick) — [Slide Topic]
- **Core Story Link**: [1 line]
- **Action Title**: [1 declarative sentence]
- **Primary Focus & Topology**: [Focal point] | `[Topology Tag]`
- **Text Skeleton**: [Tightened bullet/module outline]
```
