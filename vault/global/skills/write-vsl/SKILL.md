---
name: write-vsl
description: "Direct-response Video Sales Letter (VSL) copywriting, structure, and retention scripting. Craft high-converting video hooks, problem agitation, mechanism reveals, and delayed CTA handoffs for webinar registrations and product sales."
risk: safe
source: github
category: marketing
---

# Write VSL (`write-vsl`)

> **The VSL Retention Rule**: The purpose of the first 5 seconds is to earn the next 30 seconds. The purpose of the first 30 seconds is to eliminate skepticism. The purpose of the body is to make the core mechanism inevitable.

Use this skill to script, structure, and optimize Video Sales Letters (VSLs) and teaser invite videos for landing pages, webinars, and high-ticket sales funnels.

---

## 🎬 1. The 6-Stage High-Converting VSL Arc

```
[00:00 - 00:30] 1. Pattern Interrupt Hook
       │
       ▼
[00:30 - 02:00] 2. Pain Agitation & The False Solution
       │
       ▼
[02:00 - 05:00] 3. The New Mechanism & Core Discovery
       │
       ▼
[05:00 - 08:00] 4. Proof, Case Studies & Demonstration
       │
       ▼
[08:00 - 11:00] 5. The Free Invitation / Irresistible Value Stack
       │
       ▼
[11:00 - 12:30] 6. Scarcity, Urgency & Final Call-To-Action
```

### Stage 1: The Pattern Interrupt Hook (First 30 Seconds)
- **Objective**: Break user scrolling hypnosis immediately.
- **Rules**:
  - Never start with "Hi my name is..." or corporate pleasantries.
  - Open with a provocative question, striking visual contrast, or bold contrarian insight.
  - *Example Hook*: "95% of retail traders enter the market at the exact price institutional algorithms use as exit liquidity. In the next 90 seconds, I'll show you why your stop loss is being hunted—and the exact rule to avoid it."

### Stage 2: Pain Agitation & The False Solution
- **Objective**: Articulate the viewer's frustration better than they can articulate it themselves.
- Name the "villain" (e.g., indicator lag, conflicting signals, emotional revenge trading).
- Validate their past failures: It’s not their lack of discipline; it’s an outdated retail model.

### Stage 3: The New Mechanism (The "Aha!" Moment)
- Introduce the proprietary or unique framework (e.g., MSNR Institutional Storyline, Fractal Alignment, Liquidity Sweeps).
- Explain *why* it works where traditional approaches fail, using clear visual metaphors (e.g., large institutional orders moving the market like a whale in a swimming pool).

### Stage 4: Verifiable Proof & Live Demonstration
- Walk through real chart structures or real workflow executions.
- Highlight risk-to-reward mathematics rather than unrealistic dollar gains (maintaining ad compliance).

### Stage 5: The Value Stack & What They Receive
- Break down the specific takeaways from the live session or training.
- Highlight fast-action registration toolkits, checklists, or cheat sheets.

### Stage 6: Urgency, Scarcity & Call-to-Action
- State the hard deadline, seat limit (e.g., "Webinar room capped at 500 live attendees"), and exact next step.
- Direct their attention to the registration button below the video player.

---

## 🎙️ 2. Audio & Visual Scripting Format

Always format VSL scripts with side-by-side Audio and Visual cues:

| Timecode | Visual Display (What the viewer SEES) | Spoken Audio (What the voice SAYS) |
| :--- | :--- | :--- |
| `00:00 - 00:15` | **Visual**: Mentor at trading desk, zooming into a live candlestick chart showing a false breakout sweep. Bold text overlay: *"STOP TRADING RETAIL PATTERNS."* | *"If you're still entering trades on standard head-and-shoulders patterns, you're handing your capital directly to market makers."* |
| `00:15 - 00:45` | **Visual**: Screen recording showing clean MSNR institutional storyline levels with risk-reward ratio mapped. | *"In this exclusive live masterclass, I’ll reveal the exact 4-step execution framework we use to identify institutional direction before the move happens."* |

---

## ⚙️ 3. Technical VSL Web Embed Best Practices

1. **Aspect Ratio Preservation**: Use `aspect-ratio: 16 / 9` with `width: 100%` and `max-width: 800px; margin: 0 auto;`.
2. **Above-the-Fold Placement**: On mobile, the top edge of the VSL container must appear above `700px` viewport height.
3. **Poster Fallback**: Always provide a high-resolution, branded poster image with a glowing play button overlay so the page feels interactive even before video playback.
4. **Delayed CTA Sync (For Sales VSLs)**:
   ```javascript
   // Reveal CTA buttons when pitch timestamp is reached
   const pitchTimestampSeconds = 480; // 8 minutes
   videoElement.addEventListener('timeupdate', () => {
     if (videoElement.currentTime >= pitchTimestampSeconds) {
       document.getElementById('delayed-cta-block').classList.remove('hidden');
     }
   });
   ```

