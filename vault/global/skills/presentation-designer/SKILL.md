---
name: presentation-designer
description: "Use when creating, structuring, or designing presentations, slide decks, webinars, workshops, or course lectures. Also trigger when asked to format slides, improve slide aesthetics, choose presentation typography, design PowerPoint (.pptx) or HTML slides, or turn lecture notes and scripts into visual decks."
metadata:
  category: design
  author: antigravity
  version: "1.0.0"
  triggers: presentation, ppt, pptx, slides, slide deck, webinar slides, workshop deck, course lecture, lecture slides, presentation typography, pitch deck, html slides
  references: modalities, typography-and-themes, layout-blueprints, html-template, python-pptx-template
risk: safe
source: local
---

# Presentation Designer: Webinar, Workshop & Lecture Mastery

> **The Presentation Law**: A slide is not a teleprompter or a document; it is a visual amplifier. If an audience can read the slide faster than the presenter speaks, you have split their cognitive load and lost their attention.

Use this skill to design, structure, format, and generate visually stunning presentations tailored for **Webinars**, **Interactive Workshops**, and **Course Lectures** across both interactive HTML and native PowerPoint (`.pptx`) formats.

---

## ⚡ Quick Decision Tree: Choose Your Modality

Before writing or formatting a single slide, identify the presentation archetype:

```
                      What is the primary objective?
                                    │
       ┌────────────────────────────┼────────────────────────────┐
       ▼                            ▼                            ▼
[ High-Conversion Webinar ]  [ Interactive Workshop ]   [ Academic/Course Lecture ]
  • Persuasion & Momentum      • Active Execution         • Structured Scaffolding
  • 1 core idea per slide      • Step-by-step exercises   • Systematic frameworks
  • Fast pace (30-45s/slide)   • Timers & prompts         • Visual analogies & nuance
  • Proof, Hook, Solution, CTA • Modular sprint cadence   • Chapter markers & review
       │                            │                            │
  See `references/`            See `references/`            See `references/`
  `modalities.md#webinar`      `modalities.md#workshop`     `modalities.md#course`
```

---

## 🚫 Anti-Rationalization & Red Flags

Agents frequently try to take shortcuts that produce boring, unreadable slides. **No exceptions are permitted:**

| Agent Rationalization / Excuse | Reality & Strict Mandate |
| :--- | :--- |
| *"Bullet points are the cleanest way to summarize information."* | **BANNED.** Bullet point walls kill engagement. Group content into **Bento container cards**, 2-column comparison columns, or numbered milestone pills. |
| *"I need to fit all 5 points on one slide so the student sees everything."* | **BANNED.** If text drops below 16pt, you have failed. **Split across multiple slides.** Slides are free; cognitive bandwidth is finite. |
| *"Black text on a plain white background is minimalist."* | **BANNED.** Plain white without intentional type hierarchy, subtle surface cards, and accent colors looks like an unstyled Word document. Use curated palettes. |
| *"I'll just generate the slide deck without asking for context."* | **BANNED.** Always clarify modality (Webinar vs Workshop vs Course Lecture) and audience experience level first. |
| *"Small charts and tables centered in the middle of text look fine."* | **BANNED.** Use full-bleed layouts or a clean 40/60 two-column split. Never vertically sandwich dense tables below body text. |

---

## 🎨 The 4 Golden Visual Rules

### 1. The Typographic Hierarchy (16:9 Aspect Ratio)
- **Title / Display Headline**: 44pt - 60pt (Bold / ExtraBold; line-height: 1.1; max 7-9 words).
- **Subheaders & Section Leads**: 22pt - 28pt (Medium; color: secondary/muted).
- **Key Statistics & Numerals**: 72pt - 96pt (Monospace or heavy Display; vibrant accent color).
- **Card Body Text**: 16pt - 20pt (Regular/Medium; line-height: 1.4 - 1.5; max 3 lines per card).
- **Badges / Micro-Labels**: 11pt - 13pt (All-caps, letter-spacing +0.08em, bold pill tags).

### 2. Curated Palettes (No Plain Primaries)
Select one coherent theme based on audience and topic:
- **Obsidian Dark (Webinars & Tech)**: Background `#0B0F19`, Cards `#161F30` with border `#24334A`, Primary `#F8FAFC`, Accent Electric Indigo `#6366F1` or Emerald `#10B981`.
- **Editorial Ivory (Business & Executive Courses)**: Background `#FAF8F5`, Cards `#FFFFFF` with soft shadow, Text `#18181B`, Accent Royal Sapphire `#1D4ED8` or Burnt Terracotta `#EA580C`.
- **Botanical Sage (Wellness, Nature & Ayurwell)**: Background `#F4F6F4` / Deep `#1A2F23`, Cards `#EBF0EC`, Accent Honey Gold `#D97706`.

### 3. Layout Blueprints over Text Walls
Replace bullet lists with structured structural components:
- **Bento Grid Cards**: 3 distinct cards with icons, bold titles, and 2-sentence takeaways.
- **Side-by-Side Comparison**: Left column (Red/Muted - "The Old Broken Way") vs Right column (Emerald/Vibrant - "The New Framework").
- **Horizontal 3-Step Pipeline**: Step 1 ➔ Step 2 ➔ Step 3 with connecting chevron lines or milestone numbers.
- **Hero Statement & Stat Callout**: Giant 80pt metric + 1 sentence punchline.

### 4. Accessibility & Contrast
All body text must have a minimum contrast ratio of **7:1** against backgrounds (WCAG AAA). Never use low-contrast gray text on dark gray surfaces.

---

## 🛠️ Step-by-Step Production Protocol

Follow this 5-phase execution workflow for any slide creation request:

### Phase 1: Intake & Modality Calibration
Gather essential parameters:
1. **Format**: Interactive HTML deck vs Native PowerPoint (`.pptx`) vs Marp Markdown.
2. **Type**: Webinar (persuasion/sale), Workshop (hands-on execution), or Lecture (pedagogical mastery).
3. **Audience & Tone**: Technical, executive, beginner, or practitioner.
4. **Target Slide Count**: Typical rule: Webinar = 40-80 slides (fast); Workshop = 25-45 slides; Lecture = 20-35 slides.

### Phase 2: Narrative Arc & Outline Construction
Map content to the modality's structural framework:
- **Webinar**: Hook ➔ The Villain (root cause) ➔ 3 Epiphanies / Breakthroughs ➔ The Framework ➔ Proof Stack ➔ Offer / Next Steps.
- **Workshop**: Objective ➔ Prerequisites ➔ Sprint 1 (Concept ➔ Action Prompt with Timer ➔ Review) ➔ Sprint 2 ➔ Wrap-up.
- **Lecture**: Roadmap ➔ Conceptual Anchor (Analogy) ➔ Anatomical Breakdown ➔ Step-by-Step Deep Dive ➔ Edge Cases ➔ Knowledge Check.

### Phase 3: Visual System Selection
Lock in typography pairing and color tokens before drafting slide code:
- Modern Sans (`Plus Jakarta Sans` / `Inter`) or Editorial Serif (`Fraunces` / `Outfit`).
- Define CSS/PPTX color variables for `bg`, `card_bg`, `border`, `text_main`, `text_muted`, and `accent`.

### Phase 4: Slide Engineering & Assembly
- For **HTML Slides**: Use the zero-dependency template in `references/templates/html-slide-deck-template.html` featuring 16:9 layout, keyboard navigation (Left/Right/Space), progress meter, fullscreen, and printable CSS.
- For **PowerPoint (.pptx)**: Use the automated Python generator in `references/templates/generate_pptx_template.py` to produce pixel-perfect, native `.pptx` slides with shape cards and text boxes.

### Phase 5: Verification & Quality Audit
Evaluate against the **10-Point Slide Quality Diagnostic** below.

---

## 💯 The 10-Point Slide Quality Diagnostic

Before presenting slides to the user, score your presentation against these 10 criteria:

| # | Diagnostic Check | Passing Standard | Pass? |
| :-: | :--- | :--- | :-: |
| 1 | **No Bullet Walls** | Zero slides contain plain unordered vertical dot-bullets without container cards or visual anchors. | [ ] |
| 2 | **Hierarchy Contrast** | Headlines are at least 2.5× the font size of body text. Clear visual dominance. | [ ] |
| 3 | **Minimum Font Size** | No text is smaller than 16pt (with badges/labels minimum 11pt bold caps). | [ ] |
| 4 | **The 3-Second Rule** | The primary message of every slide can be understood within 3 seconds of viewing. | [ ] |
| 5 | **Bento / Card Structure** | Multi-concept slides use distinct container surfaces with subtle borders or backgrounds. | [ ] |
| 6 | **Color Intentionality** | Palette uses 1 primary dark/light background, 1-2 neutral surface tones, and 1 dominant accent. | [ ] |
| 7 | **Generous Margins** | Elements have at least 8% padding from slide edges (no cramped text near borders). | [ ] |
| 8 | **Modality Alignment** | Webinar has pacing/hooks; Workshop has timer/action cards; Lecture has conceptual anchors. | [ ] |
| 9 | **Speaker Support** | Slides display conclusions and visual anchors, not the verbatim spoken transcript. | [ ] |
| 10 | **Native Responsiveness** | HTML slides lock to 16:9 ratio and support keyboard nav; PPTX uses true shape elements. | [ ] |

**Scoring**:
- **10/10**: Ready to ship. Visually stunning, legible, and pedagogically sound.
- **8-9/10**: Minor typography or spacing adjustments required.
- **< 8/10**: Major revision required. Eliminate text density and convert lists into card layouts.
