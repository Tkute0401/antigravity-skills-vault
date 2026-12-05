# Layout Blueprints & Component Recipes

Never build a slide by typing unstructured paragraphs. Every slide must use a defined architectural component blueprint. Below are 8 battle-tested layout patterns designed specifically for webinars, workshops, and course lectures.

---

## Blueprint 1: The 3-Card Bento Grid (Multi-Concept / Pillars)

Use when explaining 3 core concepts, pillars, features, or takeaways.

```
┌────────────────────────────────────────────────────────────────────────┐
│ [ TAG: MODULE 02 ]                                                      │
│ The 3 Pillars of Algorithmic Scalability                               │
│                                                                        │
│ ┌──────────────────────┐ ┌──────────────────────┐ ┌──────────────────┐ │
│ │ 01. DECOUPLED STATE  │ │ 02. EVENT DRIVEN     │ │ 03. EDGE CACHE   │ │
│ │                      │ │                      │ │                  │ │
│ │ Separate compute     │ │ Asynchronous pub/sub │ │ Serve 95% of     │ │
│ │ from data storage to │ │ eliminates cascading │ │ reads directly   │ │
│ │ scale dynamically.   │ │ synchronous timeouts.│ │ from edge nodes. │ │
│ │                      │ │                      │ │                  │ │
│ │ [ Metric: -60% Cost ]│ │ [ Metric: 99.99% UP ]│ │ [ Metric: 12ms ] │ │
│ └──────────────────────┘ └──────────────────────┘ └──────────────────┘ │
└────────────────────────────────────────────────────────────────────────┘
```

### CSS Implementation
```css
.bento-grid-3 {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1.5rem;
  margin-top: 2rem;
}
.bento-card {
  background: var(--bg-surface);
  border: 1px solid var(--border-subtle);
  border-radius: 16px;
  padding: 2rem 1.75rem;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}
```

---

## Blueprint 2: The Two-Vehicle Contrast (Old Way vs. New Breakthrough)

Essential for **Webinars** and **Lectures** to destroy false assumptions and demonstrate the superiority of the new methodology.

```
┌────────────────────────────────────────────────────────────────────────┐
│ [ PARADIGM SHIFT ]                                                     │
│ Why Manual Outreach Fails at Scale                                     │
│                                                                        │
│ ┌──────────────────────────────────┐ ┌───────────────────────────────┐ │
│ │ ❌ THE TRADITIONAL VEHICLE        │ │ ✨ THE NEW ARCHITECTURE       │ │
│ │    (Fragile & Exhausting)        │ │    (Predictable & Automated)  │ │
│ │                                  │ │                               │ │
│ │ • 100 Cold calls/day             │ │ • High-intent inbound funnels │ │
│ │ • 2% Conversion rates            │ │ • 34% Automated qualification │ │
│ │ • Constant SDR burnout           │ │ • Zero cold outreach needed   │ │
│ │ • High variable labor costs      │ │ • Scalable compounding system │ │
│ │                                  │ │                               │ │
│ │ Result: Stalled Growth           │ │ Result: 4.8× Qualified Pipeline││
│ └──────────────────────────────────┘ └───────────────────────────────┘ │
└────────────────────────────────────────────────────────────────────────┘
```

### Design Notes:
- **Left Column (The Problem)**: Muted background (`rgba(239, 68, 68, 0.08)`), subtle red border, muted text.
- **Right Column (The Solution)**: Elevated background (`rgba(16, 185, 129, 0.1)`), emerald border, vibrant typography.

---

## Blueprint 3: The Hero Metric & Stat Callout

Use when establishing authority, sharing case study proof, or highlighting a single monumental fact.

```
┌────────────────────────────────────────────────────────────────────────┐
│ [ CASE STUDY: ENTERPRISE MIGRATION ]                                   │
│ Realized Production Impact                                             │
│                                                                        │
│       ┌─────────────────────────────────────────────────────────┐      │
│       │                      -84%                               │      │
│       │                 CLOUD INFRA COST                        │      │
│       └─────────────────────────────────────────────────────────┘      │
│                                                                        │
│  "By refactoring our monorepo queues to durable serverless workflows, │
│   we eliminated idle compute overhead across 45 microservices."       │
│                                                                        │
│  ─ Verified Production Benchmark (Q3 Engineering Audit)                │
└────────────────────────────────────────────────────────────────────────┘
```

### PPTX / CSS Coordinates:
- Metric numeral: `80pt - 96pt` bold tabular digits.
- Unit / label directly underneath: `16pt` bold uppercase tracking.
- Context quote: `20pt` with max width `60ch` centered.

---

## Blueprint 4: The 4-Step Sequential Pipeline

Use for workshop sprint roadmaps, algorithm pipelines, or course frameworks.

```
┌────────────────────────────────────────────────────────────────────────┐
│ [ THE IMPLEMENTATION BLUEPRINT ]                                       │
│ The 4 Steps to Production Deployment                                   │
│                                                                        │
│  ┌───────────┐    ┌───────────┐    ┌───────────┐    ┌───────────┐      │
│  │  STEP 01  │ ──►│  STEP 02  │ ──►│  STEP 03  │ ──►│  STEP 04  │      │
│  │ Audit &   │    │ Normalize │    │ Ingest &  │    │ Deploy &  │      │
│  │ Schema    │    │ Tokens    │    │ Vectorize │    │ Monitor   │      │
│  │           │    │           │    │           │    │           │      │
│  │ 15 Mins   │    │ 20 Mins   │    │ 30 Mins   │    │ Continuous│      │
│  └───────────┘    └───────────┘    └───────────┘    └───────────┘      │
└────────────────────────────────────────────────────────────────────────┘
```

---

## Blueprint 5: The Interactive Workshop Exercise Card

Essential for live workshops. Contains instructions, timer badge, and output specification.

```
┌────────────────────────────────────────────────────────────────────────┐
│ ┌──────────────────────┐                                               │
│ │ ⏱️ EXERCISE: 15 MINS │  CHALLENGE #2: CONFIGURE THE EMBEDDING PIPELINE│
│ └──────────────────────┘                                               │
│                                                                        │
│ ┌─────────────────────────────────────┐ ┌────────────────────────────┐ │
│ │ INSTRUCTIONS:                       │ │ EXPECTED OUTPUT:           │ │
│ │ 1. Clone the starter repository:    │ │                            │ │
│ │    `git checkout step-02`           │ │ ✓ HTTP 200 on `/embed`     │ │
│ │ 2. Set chunk size to 512 tokens     │ │ ✓ Vector dimension: 1536   │ │
│ │    in `config.yaml`                 │ │ ✓ Latency < 120ms          │ │
│ │ 3. Run test runner:                 │ │                            │ │
│ │    `npm run test:vectors`           │ │ ⚠️ Common Pitfall:         │ │
│ │                                     │ │ Do not forget API key      │ │
│ │ Need help? Drop "?" in the chat.    │ │ in your local `.env`.      │ │
│ └─────────────────────────────────────┘ └────────────────────────────┘ │
└────────────────────────────────────────────────────────────────────────┘
```

---

## Blueprint 6: The Conceptual Framework / Anatomy Diagram

Use for Course Lectures to deconstruct an architecture or mental model.

```
┌────────────────────────────────────────────────────────────────────────┐
│ [ ARCHITECTURAL ANATOMY ]                                              │
│ How Retrieval-Augmented Generation (RAG) Actually Works                │
│                                                                        │
│  ┌────────────────┐     ┌────────────────┐     ┌────────────────┐      │
│  │ 1. USER QUERY  │ ──► │ 2. HYBRID RETR │ ──► │ 3. LLM SYNTHESIS│     │
│  │ Raw prompt     │     │ Dense vector + │     │ Ingests chunks │      │
│  │ from client    │     │ BM25 keyword   │     │ + context      │      │
│  └────────────────┘     └────────────────┘     └────────────────┘      │
│                                  ▲                                     │
│                                  │ (Knowledge Base)                    │
│                         ┌────────────────┐                             │
│                         │ VECTOR STORE   │                             │
│                         │ Chunked docs   │                             │
│                         └────────────────┘                             │
└────────────────────────────────────────────────────────────────────────┘
```

---

## Blueprint 7: The Webinar Offer / Stack Slide

Use at the climax of a Webinar to make the offer irresistible and crystal clear.

```
┌────────────────────────────────────────────────────────────────────────┐
│ [ SPECIAL WEBINAR ENROLLMENT ]                                         │
│ Everything Included in The Masterclass Today                           │
│                                                                        │
│ ┌───────────────────────────────────────────────────────┬────────────┐ │
│ │ Component Breakdown                                   │ Real Value │ │
│ ├───────────────────────────────────────────────────────┼────────────┤ │
│ │ • 8-Week Live Implementation Sprints                  │ $2,400     │ │
│ │ • Complete Production Codebase & Starter Kits         │ $1,500     │ │
│ │ • 1-on-1 Architecture Review with Senior Staff        │ $1,000     │ │
│ │ • Bonus: 50+ Tested Conversion Templates Deck         │ $600       │ │
│ ├───────────────────────────────────────────────────────┴────────────┤ │
│ │ TOTAL VALUE: $5,500  ──►  YOUR TUITION TODAY: $997 (or 3x $375)     │ │
│ └────────────────────────────────────────────────────────────────────┘ │
│                                                                        │
│  [ ENROLL NOW AT: ayurwell.com/mastery ] ── Risk-Free 30-Day Guarantee │
└────────────────────────────────────────────────────────────────────────┘
```
