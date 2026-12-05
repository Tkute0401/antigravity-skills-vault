---
description: "Meta compliance rules for landing pages, VSLs, countdown timers, popups, ad-to-page message match, legal footers, and Pixel/CAPI tracking."
metadata:
  tags: [landing-pages, vsl, countdown-timers, fake-scarcity, popups, pixel, capi]
  source: custom
---

# Landing Pages, VSLs & Funnel Compliance

Meta's automated crawlers and human reviewers reject ads at the **domain/URL level** when the destination triggers **Non-Functional Landing Page**, **Disruptive Content**, or **Unacceptable Business Practices**.

---

## 1. "Non-Functional Landing Page" Triggers (Beyond 404s)

- **The Delayed VSL Buy-Button Trap**: Hiding the price, offer summary, or CTA button until the user watches X minutes of a VSL. Meta's bot sees a page with no actionable purchase/navigation path and flags it.
  - *Fix*: Display the core offer summary, price/CTA, and navigation **immediately on load** (VSL can sit above or alongside it as supplementary).
- **Immediate Full-Screen Popups / Interstitials**: Popups firing on page load or hiding the close (`X`) button.
  - *Fix*: Never block initial viewport content; use gentle scroll/exit triggers with an obvious close button.
- **Forced Interaction Walls**: Requiring an email/quiz click before showing *what* the page is actually about.
- **Slow Mobile Render / Bot Mismatch**: Heavy JS failing to render for Meta's crawler, or showing different content to bots vs. humans (cloaking).

---

## 2. "Disruptive Content" & Fake Scarcity Traps

- **Evergreen / Resetting Countdown Timers**: Timers (e.g., *"Expires in 04:59"*) that reset on page refresh or incognito mode are flagged as **deceptive marketing**.
  - *Fix*: Remove evergreen timers. Only use timers tied to a **real, verifiable calendar deadline** (e.g., live webinar start time or cohort close).
- **Fake Inventory / Spot Scarcity**: *"Only 2 spots left!"* on unlimited digital products.
- **Fake Live Chat Widgets**: Automated bots pretending a human agent is typing in real time.
- **Ad-to-Page Message Mismatch**: Clean, educational ad → aggressive *"LAST CHANCE"* hyper-hype sales page. Keep tone, promise, and mechanism consistent.

---

## 3. Mandatory Footer & Trust Signals

Every Meta ad destination page MUST have visible, working links in the footer:
- **Privacy Policy** & **Terms of Service**
- **Contact Information** (real email / business address / support link)
- **Meta Non-Affiliation Disclaimer**: *"This site is not a part of the Facebook website or Facebook Inc. Additionally, this site is NOT endorsed by Facebook in any way."*
- **Niche Disclaimers** (where applicable):
  - *Finance/Education*: *"Educational purposes only. Results are not typical and require discipline; trading/investing involves risk."*
  - *Health/Wellness*: *"Not intended to diagnose, treat, cure, or prevent any disease. Consult a qualified professional."*

---

## 4. Pixel & Conversions API (CAPI) Data Hygiene

- **Health & Regulated Verticals**: Never pass sensitive medical conditions, diagnoses, or prohibited personal-attribute strings inside custom event names, URL parameters, or CAPI payloads—Meta flags and restricts domains for sensitive health-data sharing.
- Use clean, standard events (`PageView`, `Lead`, `ViewContent`, `InitiateCheckout`, `Purchase`) with generic event/product IDs.
