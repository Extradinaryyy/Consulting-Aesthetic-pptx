# Layer 2: Logic-to-Visual Taxonomy (Zelazny Dual-Realm + 20 Consulting Archetypes)

> **Golden Rule:** Visual geometry must mirror logical topology 1:1. Never sacrifice logical accuracy to copy a pretty shape (e.g., never cram two parallel branches into a vertical funnel).

---

## Part 1: Quantitative Realm — Gene Zelazny's 5 Comparisons (When Data Exists)

| Data Relationship | Cue Words in Action Title | Primary Visual Form | Consulting Execution Rule |
| :--- | :--- | :--- | :--- |
| **1. Component** | share, mix, breakdown, composition | **2D Pie / Donut / Stacked Column / Mekko** | Use clean flat **2D Pie / Donut** for single-total share breakdowns (`≤5` slices, direct labels, zero 3D); Stacked Column across multiple groups/years; Mekko for size × share. |
| **2. Item** | ranking, largest, exceeds, versus | **Horizontal Bar Chart** | Sort descending; gray out baseline bars and color **only** the focal item. |
| **3. Time Series** | growth, CAGR, evolution, bridge | **Line / Column / Waterfall Bridge** | Use Waterfall for A→B variance/cost/margin walks; direct-label endpoints instead of bottom legends. |
| **4. Distribution** | concentration, range, age/size band | **Histogram / Distribution Column** | Highlight the target risk band or clinical threshold with a crisp vertical dashed cutoff line. |
| **5. Correlation** | relationship, trade-off, portfolio | **Scatter / Bubble / 2×2 Matrix** | Scale bubble area by market size or volume; label quadrants explicitly. |

> **Native Chart Engineering Mandate (原生图表规范):** Whenever verified quantitative data exists, always build **native editable OpenXML `<c:chartSpace>` charts backed by an embedded `.xlsx` workbook** (so users can double-click to edit raw numbers in PowerPoint). Strictly **ban 3D pie and 3D bar/column charts**; remove background gridlines; place direct numeric labels above bars/points; and highlight focal data points (`<c:dPt>`) **exclusively** in the deck's locked theme accent color.

---

## Part 2: Conceptual & Healthcare Consulting Realm — 15 Non-Chart Archetypes

### Group A — Flows, Paths & Logic Trees
1. **Inverted Funnel (逐级收敛漏斗)**
   - *True Logic*: Sequential population filtering, drop-off, or narrowing eligibility (`100% → X% → Y%`).
   - *Signature Move*: Highlight the exact bottleneck/unmet-need layer with a horizontal dashed focal cut-through extending into right-aligned borderless diagnostics.
   - *FORBIDDEN*: Never use for parallel mutually exclusive cohorts.
2. **Decision Tree / Node Split (决策分流树)**
   - *True Logic*: Upstream screening/assessment converging at a triage threshold (`e.g., RADS / >8mm`), then **branching cleanly into parallel pathways** (e.g., High-Risk Biopsy // Low-Risk Surveillance).
   - *Signature Move*: Left-to-right or top-down convergence into an explicit triage node, splitting into clearly separated parallel tracks with right/bottom-aligned outcomes.
3. **Swimlane / Patient Journey (多维泳道图)**
   - *True Logic*: Chronological stages (horizontal) crossed with distinct actors, clinical layers, or technologies (vertical, **≤4–5 lanes**).
   - *L.E.K. Healthcare Classic 4 Lanes*: (1) Clinical Milestones → (2) Stakeholders → (3) Friction / Drop-off Points (focal highlight) → (4) Technology Intervention Opportunities.
4. **Issue / Driver Tree (逻辑拆解树)**
   - *True Logic*: MECE decomposition of a market sizing formula, cost driver, or root-cause hierarchy from left to right.
5. **Value Chain (价值链 / 产业链)**
   - *True Logic*: End-to-end operational or industry ecosystem (Upstream → Midstream → Downstream) with overlaid pain-point callouts or margin/value capture highlights.
6. **Closed-Loop / Management Cycle (全周期闭环图)**
   - *True Logic*: Continuous clinical or operational lifecycle with explicit feedback/re-entry arrows (e.g., oncology management with a U-turn loop for *drug resistance → re-sequencing* or *post-op MRD recurrence*).
7. **Sequential Progression / Roadmap (阶段演进 — 6-Variant Anti-Repetition Toolkit)**
   - *True Logic*: Strict chronological phases, clinical escalation steps, or regulatory/clinical milestones (`Step 1 → 2 → 3 → 4`).
   - *Anti-Repetition Rule*: **Ban mechanical AI template repetition** (never repeat heavy clichés like interlocking chevrons or identical 3-column cards back-to-back across consecutive pages). Rotate deliberately across 6 executive sequential forms based on visual weight:
     1. **Connected Node Track** (`●━━━●━━━●━━━●` with stepped-color dots & clean labels below — lightest; ideal when paired with a rich BioRender schematic above).
     2. **Stepped Underline Tabs** (borderless text headers + `2pt` monotonic stepped bottom underline + subtle `›` separators — Goldman/McKinsey ultra-refined editorial style).
     3. **Numbered Square Badges + Hairline Arrows** (`[1] Label ──▸ [2] Label` — L.E.K. precision engineering look).
     4. **Top-Bar Header Strips** (`3pt` monotonic top accent rule over ultra-light neutral strip + tiny `▸` — clean column separation without heavy solid blocks; *never* left vertical bars).
     5. **Ascending Escalation Steps** (subtle stepped height/elevation when sequence also represents increasing invasiveness, accuracy, or maturity).
     6. **Interlocking Chevrons** (`homePlate` + `chevron` — heaviest visual weight; reserve for slides without a competing hero illustration).

### Group B — Contrasts, Evaluations & Cores
8. **Core & Orbit / Interlocking Pinwheel (中心核心 + 环绕支撑)**
   - *True Logic*: One central anchor (e.g., Gold Standard Pathology or Core Platform) surrounded by `3–5` non-sequential supporting modalities or entry barriers.
   - *Signature Move*: Clean central geometric diagram flanked by **completely borderless** left/right text blocks.
   - *FORBIDDEN*: Never use when items have strict sequential causality.
9. **Before / After Transformation Bridge (现状 vs 破局左右对比)**
   - *True Logic*: Contrasting legacy pain points ("Status Quo") against a future target state ("With Technology X").
   - *Signature Move*: Strict row-for-row horizontal parity across left/right columns connected by a bold central transition arrow naming the enabling catalyst.
10. **Harvey Balls Capability Scorecard (定性能力评估矩阵)**
    - *True Logic*: Multi-criteria qualitative comparison of technologies, competitors, or options where fake numeric precision would mislead.
    - *Signature Move*: Borderless table with crisp filled/half/empty visual dot ratings (`●●●` / `●●○` / `●○○`) + bottom legend.
11. **2×2 Strategic Positioning Matrix (战略定位四象限)**
    - *True Logic*: Positioning modalities or players across two continuous strategic axes (e.g., *Noninvasiveness vs. Diagnostic Accuracy*).
12. **Borderless High-Density Matrix Table (投行/IPO 极简无竖框表)**
    - *True Logic*: Precise multi-attribute reference (guidelines by region, competitor specs, payment mechanisms).
    - *Signature Move*: Zero vertical gridlines, `0.5pt` light-gray horizontal rules, solid or bold-underlined header, focal row softly tinted.

### Group C — Asymmetric Synthesis, Anchors & Domain Schematics
13. **2/3 Exhibit + 1/3 Takeaway Split (MBB 非对称主副栏)**
    - *True Logic*: One rich chart, map, or diagram (60–70% width) paired with 2–3 unboxed "So What?" callouts (30–40% width) with aligned baselines.
14. **Big Number + Context Anchor (震撼数据锚点)**
    - *True Logic*: Establishing macro urgency (epidemiology burden, 5-year survival gap early vs. late stage) via oversized focal statistics paired with concise clinical context.
15. **Scientific Schematic / Stage-Gate Pipeline (具象机制与研发管线图)**
    - *True Logic*: Explaining biological mechanisms (ctDNA, methylation), physical procedures (bronchoscopy, TTNB), or R&D clinical pipelines.
    - *Signature Move*: Use a clean, domain-accurate schematic (BioRender-grade vector illustration or Stage-Gate grid) as the sole Hero Visual rather than abstract boxes or generic icons.

---

## Part 3: Spatial Composition, Deck-Mode Split & Media Decision Rules

1. **Deck-Mode Visual Execution Split (`Presentation-Deck` vs. `Read-Deck`)**:
   - **`Presentation-Deck`（演讲 / 路演版）**: Reserve **≥35% canvas whitespace**, strongly favor borderless space over boxed modules, and commit to **≤1 primary exhibit** per slide so a room grasps the takeaway in 10 seconds.
   - **`Read-Deck`（独立阅读型深度报告 / IPO / CDD）**: Maintain **≥20% breathing whitespace**, allow structured dual-zone synergy (**Hero Visual/Chart + Analytical Matrix/Table**), and ensure standalone comprehension with explicit boundaries/caveats.
2. **One Hero Visual & Anti-All-Text Inertia Rule (反全页纯文字表格惯性 + 不限图型按逻辑选图 + 超载主动拆页)**:
   - Every slide must feature **1 unmistakable visual focal point** (`35–55%` visual attention) — never default to an "all-text / all-table" page out of inertia! Actively translate at least 1 analytical module into **whichever chart or visual medium best fits the data and logic** — whether a **native 2D `<c:chartSpace>` data chart** (2D pie/donut, bar/column, line, stacked column, waterfall, scatter/bubble, histogram), a **conceptual/strategic diagram** (funnel, decision tree, swimlane, `2×2` matrix, visual Gantt, value chain, logo map), a **BioRender scientific/device schematic**, or **editorial photography with gradient scrim** (*never limit yourself to a fixed subset of 3–4 visual types*).
   - **Proactive Overload Split (`≥3` dense topics on 1 page)**: If a user asks to fit `≥3` heavy modules onto 1 slide such that all charts/graphics would be squeezed out by 4,000+ chars of tables, proactively offer in Layer 1/2 to **trim copy by 30% for a fitting chart/visual** or **split into 2 visual-first slides**.
3. **Anti-Mechanical Repetition & Clean Grid Reuse Rule (反机械套模板，允许同章干净骨架复用)**:
   - **Hard Ban**: Never mechanically repeat AI-style template clichés across consecutive slides (e.g., consecutive interlocking chevrons, consecutive identical 3-column card grids).
   - **Allowed Executive Consistency**: Following real top-tier consulting deck grammar, **parallel slides within the same chapter** (e.g., consecutive cancer-type or regional deep dives) **may intentionally reuse the same clean structural grid skeleton** consistent with the target firm's style — switching only the primary visual or chart type as the data/logic requires.
4. **Layer 2 Gate — 5-Line Layout Blueprint** (always present with Layer 1 Brief before coding):
   - **Archetype Selected**: `[Name from the 20 archetypes]`
   - **Hero Visual & Media**: `[Native Vector / Data Chart / BioRender Schematic / Borderless Table]`
   - **Spatial Split**: `[e.g., Top 22% Path + Middle 62% Parallel Split + Bottom 16% Key Analysis]`
   - **Framing Strategy**: `[Which areas are borderless vs. subtly tinted vs. tabular]`
   - **Logic Fidelity Proof**: `[1 sentence verifying why this geometry matches Layer 1's topology without distortion]`
