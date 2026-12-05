---
name: landing-page-generator
description: "Architect and generate high-converting, mobile-first, single-file landing pages for webinars, digital products, and lead generation. Includes GoHighLevel (GHL) container breakouts, above-the-fold VSL placement, countdown timers, and form CRO."
risk: safe
source: community
category: marketing
---

# Landing Page Generator (`landing-page-generator`)

> **The Conversion Law**: A landing page has only ONE job—to earn the next click. Every headline, visual anchor, trust badge, and form field either drives momentum toward that action or bleeds visitors.

Use this skill to build, refactor, and audit production-ready, ultra-high-converting landing pages packaged into clean single-file HTML/CSS/JS architecture compatible with GoHighLevel (GHL), WordPress, Webflow embeds, and static CDNs.

---

## ⚡ The 5 Core Principles of High-Converting Landing Pages

1. **Above-the-Fold Clarity (The 5-Second Test)**:
   - Within 5 seconds, a visitor must understand:
     1. What is this?
     2. Who is it for?
     3. What will I get / learn?
     4. What specific action do I take right now?
   - The Video Sales Letter (VSL) or Hero Key Visual MUST be above the fold on both desktop and mobile screens.

2. **GHL Container Breakout Protocol**:
   - For GoHighLevel custom code elements, always enforce:
     ```css
     .ghl-breakout-wrapper {
       width: 100vw !important;
       max-width: 100vw !important;
       margin-left: calc(-50vw + 50%) !important;
       margin-right: calc(-50vw + 50%) !important;
       padding: 0 !important;
       position: relative;
       overflow-x: hidden;
     }
     ```

3. **Floating Urgency & Schedule Badges**:
   - Persistent upper-right floating pill displaying:
     - Live pulsing red status dot
     - Day, Date, Time (with timezone)
     - Quick "Claim Seat" action button

4. **Zero-Friction Form CRO**:
   - Maximum 3 fields on initial lead capture: Name, WhatsApp Mobile Number, Email Address.
   - Dual-mode support: Seamless integration with embedded GHL iframes (`api.leadconnectorhq.com`) and native HTML fallback forms redirecting to confirmation pages.

5. **Strict Policy & Meta Compliance**:
   - No get-rich-quick claims, guaranteed ROI promises, or personal negative shaming.
   - Mandatory financial risk disclosures and Meta Platforms non-affiliation statements.

