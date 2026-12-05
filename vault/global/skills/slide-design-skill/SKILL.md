---
name: slide-design-skill
description: "Design high-contrast, visually stunning 16:9 presentation slides and decks for webinars, masterclasses, and pitches. Enforces anti-bullet-point bento card architecture, visual hierarchy, and modern typography."
risk: safe
source: github
category: design
---

# Slide Design Skill (`slide-design-skill`)

> **The Presentation Commandment**: Slides are not your teleprompter; they are the visual amplifier of your spoken word. If a slide can be read without the speaker, it is a document, not a presentation.

Use this skill to design, structure, and code presentation decks (HTML/CSS slide engines, Tailwind/React slides, or PowerPoint `.pptx` blueprints) tailored for high-converting webinars, workshops, and technical keynotes.

---

## 🎨 1. The Core Slide Architecture Rules

1. **Fixed 16:9 Widescreen Aspect Ratio**:
   - Standard canvas dimensions: `1920px × 1080px`.
   - Safe content zone: `1600px × 900px` (with `160px` horizontal and `90px` vertical margins to prevent edge clipping on projectors/displays).

2. **The Anti-Bullet-Point Rule**:
   - **BANNED**: Long vertical lists of 5–8 bullet points in 18px gray text.
   - **MANDATORY**: Convert list items into **Bento Container Cards**, step-by-step process flows, or big-number metric callouts with icons and bold headers.

3. **Single Core Idea Per Slide**:
   - Each slide must communicate exactly ONE idea. If explaining 3 concepts, use 3 sequential slides or a 3-column bento comparison where elements light up progressively.

4. **Typography Contrast & Scale**:
   - Slide Title: `48px` to `64px` (Bold/Extrabold, high contrast).
   - Card Headers: `24px` to `28px`.
   - Card Supporting Text: `16px` to `18px` (High-contrast muted gray `#94A3B8`).
   - Maximum text density: Under 40 words per slide.

---

## 📐 2. The Standard 6-Slide Masterclass Sequence

| Slide # | Slide Type | Layout Blueprint | Visual Elements |
| :--- | :--- | :--- | :--- |
| **01** | **Title / Hook** | Split-screen: Left = Giant H1 + Subtitle + Host Pill; Right = Hero visual or branded emblem. | Glow badge, speaker photo, date/time stamp. |
| **02** | **Agenda / Roadmap** | Horizontal 4-step progress timeline or 4-box bento grid. | Step numbers `01, 02, 03, 04`, clean icons, minimal 3-word labels. |
| **03** | **The Big Problem** | High-contrast warning container (Red/Amber accents on dark background). | Side-by-side: "Old Retail Trap" vs "Institutional Reality". |
| **04** | **The Core Framework** | 3-Card Bento Layout detailing the unique mechanism (e.g., Structure, Liquidity, Execution). | Cyan accent highlights, candlestick snippet or architecture diagram. |
| **05** | **Live Case Study / Proof**| Full-bleed chart screenshot with annotated callout pills and risk-reward ratio labels. | Highlighted entry zone, stop loss, and target levels with explanatory tags. |
| **06** | **Action / Next Step** | Focused central card with clear next step (e.g., Q&A, registration link, or fast-action checklist). | High-contrast CTA pill, QR code, and VIP group join link. |

---

## 💻 3. Zero-Dependency HTML/CSS Slide Template

When generating presentations for live browsers or OBS streaming, use this standalone 16:9 responsive template:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Masterclass Presentation Deck</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      background: #030712;
      color: #F8FAFC;
      font-family: system-ui, -apple-system, sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      overflow: hidden;
    }
    .slide-viewport {
      width: 100vw;
      height: 56.25vw; /* 16:9 aspect ratio */
      max-height: 100vh;
      max-width: 177.78vh;
      position: relative;
      background: radial-gradient(circle at top right, rgba(0,242,254,0.08), transparent 40%), #06080F;
      border: 1px solid rgba(255,255,255,0.08);
      padding: 5%;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }
    .slide-header { font-size: 2.5vw; font-weight: 800; color: #FFFFFF; }
    .slide-header span { color: #00F2FE; }
    .bento-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 2vw;
      margin-top: 3vw;
    }
    .bento-card {
      background: rgba(255,255,255,0.03);
      border: 1px solid rgba(255,255,255,0.08);
      border-radius: 1vw;
      padding: 2vw;
      transition: border-color 0.2s;
    }
    .bento-card:hover { border-color: #00F2FE; }
    .bento-num { font-size: 1.5vw; font-weight: 700; color: #00F2FE; margin-bottom: 0.8vw; }
    .bento-title { font-size: 1.3vw; font-weight: 600; margin-bottom: 0.5vw; }
    .bento-desc { font-size: 0.9vw; color: #94A3B8; line-height: 1.4; }
  </style>
</head>
<body>
  <div class="slide-viewport">
    <div class="slide-header">Masterclass Agenda: <span>The 4 Pillars</span></div>
    <div class="bento-grid">
      <div class="bento-card">
        <div class="bento-num">01</div>
        <div class="bento-title">Market Structure</div>
        <div class="bento-desc">Mastering swing highs, swing lows, and institutional storylines.</div>
      </div>
      <div class="bento-card">
        <div class="bento-num">02</div>
        <div class="bento-title">Liquidity Sweeps</div>
        <div class="bento-desc">Spotting retail stop runs before big moves occur.</div>
      </div>
      <div class="bento-card">
        <div class="bento-num">03</div>
        <div class="bento-title">Execution Rules</div>
        <div class="bento-desc">Mathematical risk-to-reward entries with 1:3+ targets.</div>
      </div>
    </div>
    <div style="font-size: 0.9vw; color: #64748B;">Zodiac Trading School • Confidential Masterclass Deck</div>
  </div>
</body>
</html>
```

