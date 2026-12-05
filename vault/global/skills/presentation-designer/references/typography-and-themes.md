# Typography & Color Systems for High-Impact Presentations

Great presentation design is 80% typography, 15% color contrast, and 5% spatial restraint. Follow these calibrated systems to ensure presentations look modern, authoritative, and effortlessly readable on desktop monitors, TVs, and projector screens.

---

## 1. The Typographic Scale (16:9 Aspect Ratio)

Presentations operate on a different viewing distance than websites or books. Text must be legible at a glance from across a room or on a split-screen laptop window.

### Standard 16:9 Scale Table (Based on 1920 × 1080px Canvas)

| Role | PPT Font Size | CSS Rem / Px | Font Weight | Line Height | Max Character Length |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Hero Slide Title** | 52pt – 64pt | 3.5rem (56px) | 700 / 800 | 1.05 – 1.15 | 35 characters (~6–8 words) |
| **Slide Header** | 36pt – 44pt | 2.5rem (40px) | 700 | 1.15 – 1.20 | 45 characters (~8–10 words) |
| **Section Lead / Subheader** | 22pt – 26pt | 1.5rem (24px) | 500 / 600 | 1.30 – 1.40 | 70 characters (~12–15 words) |
| **Hero Stat / Metric** | 72pt – 96pt | 5.0rem (80px) | 800 / 900 | 1.00 | 4–6 characters (e.g. `94%`, `10x`) |
| **Card Body Text** | 16pt – 20pt | 1.125rem (18px) | 400 / 500 | 1.45 – 1.55 | 60 characters per line (max 3 lines) |
| **Pill Badges & Tags** | 11pt – 13pt | 0.8125rem (13px)| 700 | 1.00 | Uppercase with `+0.08em` tracking |
| **Captions & Footnotes** | 11pt – 12pt | 0.75rem (12px) | 400 | 1.30 | Secondary reference only |

> ⚠️ **The 16pt Hard Floor**: In PowerPoint or HTML slides, never render body text below 16pt (18px). If text cannot fit at 16pt+, the slide contains too much content. Split it into multiple slides.

---

## 2. Curated Font Pairings

Never use default fonts (Calibri, Times New Roman, Arial). Use one of these battle-tested pairings:

### Pairing 1: Modern Tech & SaaS (Clean, Confident, Contemporary)
- **Display / Headers**: `Plus Jakarta Sans` or `Syne` (Weights: 700, 800)
- **Body & Data**: `Inter` or `Plus Jakarta Sans` (Weights: 400, 500)
- **Google Fonts Import**:
  ```html
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
  ```

### Pairing 2: Executive & Editorial (Authority, Elegance, Thought Leadership)
- **Display / Headers**: `Fraunces` or `Playfair Display` (Weights: 700, Italic accents)
- **Body & Data**: `Outfit` or `Inter` (Weights: 400, 500)
- **Google Fonts Import**:
  ```html
  <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,600;700&family=Outfit:wght@400;500;600&display=swap" rel="stylesheet">
  ```

### Pairing 3: Developer & Technical Workshop (Precision, Code-Literate, Rigorous)
- **Display / Headers**: `Space Grotesk` (Weight: 700)
- **Body**: `DM Sans` (Weight: 400, 500)
- **Code & Numerics**: `JetBrains Mono` (Weights: 500, 700)
- **Google Fonts Import**:
  ```html
  <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@600;700&family=DM+Sans:wght@400;500;700&family=JetBrains+Mono:wght@400;500;700&display=swap" rel="stylesheet">
  ```

### Pairing 4: High-Impact Creative (Punchy, Modern, Bold)
- **Display / Headers**: `Cabinet Grotesk` or `Clash Display`
- **Body**: `General Sans` or `Satoshi`

---

## 3. Curated Color Palettes

Each palette provides full background, surface, text, border, and accent tokens engineered for high contrast (WCAG AAA >= 7:1 for text).

### Palette A: Obsidian Dark (Default for Webinars, Product Launches & Tech)
*Dark themes reduce eye fatigue, increase dramatic focus, and look ultra-sleek in video streams.*

```css
:root {
  --bg-primary: #0A0E17;        /* Deep obsidian midnight */
  --bg-surface: #141B2D;        /* Elevated card surface */
  --bg-surface-hover: #1E2842;  /* Interactive hover card */
  --border-subtle: #24304A;     /* 1px crisp container border */
  --text-primary: #F8FAFC;      /* Pure white-slate (95% luminance) */
  --text-muted: #94A3B8;        /* Slate 400 for secondary copy */
  --accent-primary: #6366F1;    /* Electric Indigo */
  --accent-secondary: #06B6D4;  /* Cyan Glow */
  --accent-highlight: #10B981;  /* Emerald Affirmation / Green */
}
```

### Palette B: Warm Editorial Ivory (Executive Courses, Strategy, Academia)
*A sophisticated, warm daylight palette that avoids clinical, blinding stark white.*

```css
:root {
  --bg-primary: #FAF8F5;        /* Warm alabaster cream */
  --bg-surface: #FFFFFF;        /* Crisp card surface */
  --bg-surface-hover: #F4EFEA;  /* Soft tinted card hover */
  --border-subtle: #E7DFD5;     /* Subtle warm border */
  --text-primary: #1C1917;      /* Warm charcoal noir */
  --text-muted: #665F58;        /* Warm stone secondary */
  --accent-primary: #1D4ED8;    /* Royal Deep Sapphire */
  --accent-secondary: #C2410C;  /* Burnt Sienna Terracotta */
  --accent-highlight: #047857;  /* Deep Emerald Forest */
}
```

### Palette C: Botanical Harmony (Ayurveda, Health, Wellness, Nature)
*Designed specifically for holistic health, Ayurwell, ecology, and mindful lifestyle.*

```css
:root {
  --bg-primary: #0F1E17;        /* Deep Forest Pine (or Light: #F4F7F4) */
  --bg-surface: #182C22;        /* Moss Card Surface */
  --border-subtle: #2B4536;     /* Herbal Border */
  --text-primary: #F2F7F3;      /* Crisp Sage White */
  --text-muted: #A3B8AB;        /* Soft Lichen Secondary */
  --accent-primary: #E5A93C;    /* Golden Turmeric / Honey */
  --accent-secondary: #C86D51;  /* Earth Terracotta */
  --accent-highlight: #34D399;  /* Spring Herbal Mint */
}
```

### Palette D: High-Energy Cyber Workshop (Coding, AI, Product Sprints)
```css
:root {
  --bg-primary: #090A0F;        /* Cyber Charcoal */
  --bg-surface: #121520;        /* Container Card */
  --border-subtle: #23293D;     /* Frame border */
  --text-primary: #FFFFFF;      /* Clean White */
  --text-muted: #8E9BB0;        /* Neutral Tech */
  --accent-primary: #A855F7;    /* Neon Purple */
  --accent-secondary: #EC4899;  /* Hot Pink Accent */
  --accent-highlight: #22C55E;  /* Terminal Green */
}
```

---

## 4. Typography Implementation Rules

1. **One Hierarchy Dominant per Slide**: At 20 feet away, only ONE element should command visual priority (either a bold headline, a 72pt stat, or a highlighted comparison card).
2. **Measure & Line Length**: Keep body text constrained between **35 and 65 characters per line**. Wide lines stretching across a 1920px screen cause saccade fatigue and reading drop-off.
3. **Contrast Verification**: Never use gray text on gray backgrounds. Text contrast must pass 7:1 against card backgrounds.
4. **Pill Badges for Context**: Place a small 12pt uppercase pill tag (e.g. `PHASE 01 // FOUNDATION` or `CASE STUDY`) above the main slide title to immediately orient the viewer.
