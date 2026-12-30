# Continuous Evolution: Ingesting New Human Benchmark Decks

> **Why this matters:** Human consultants build intuition by studying great slides and saving reusable components into their team's Slide Library. This workflow lets `consulting-aesthetic-pptx` grow smarter every time the user shares a great reference deck or review feedback.

---

## 1. Ingesting New Benchmark Slides Into a Pack

When the user says *"study slides X, Y, Z from this PPTX"* or *"add this deck's style to our library"*:

1. **Profile the Benchmark Slides** (quantitative audit):
   - Inspect character density (`Read-Deck` vs. `Presentation-Deck`), font cascade, line weights (`0.25pt–2pt`), shadow counts, image sizes/types, and color frequencies.
2. **Extract Reusable Native Vector Components**:
   - Run [extract_vector_components.ps1](../scripts/extract_vector_components.ps1) on slides containing high-craft custom geometries (`<a:custGeom>`, interlocking shapes, specialized funnels, callout frames) and save clean XML fragments under `resources/packs/<pack-name>/components/`.
3. **Catalog the Archetype**:
   - Append a concise entry to `resources/packs/<pack-name>/pack.md` recording:
     - Source slide number & title
     - True logical topology it serves (and what NOT to use it for)
     - Hero Visual & spatial split ratio
     - Exact color/line-weight fingerprint
     - Reusable component filenames (if extracted)

---

## 2. Ingesting New Review Feedback

Whenever a senior reviewer or user flags an AI tell, layout flaw, or domain-specific phrasing rule:
- If **universal** (applies to any consulting deck) → append to [04-anti-ai-slop-gate.md](./04-anti-ai-slop-gate.md) or [02-logic-to-visual-taxonomy.md](./02-logic-to-visual-taxonomy.md).
- If **firm/industry-specific** (e.g., a client's ban on a certain color or a specific HKEX disclaimer) → append to the relevant `resources/packs/<pack-name>/pack.md`.
