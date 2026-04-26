# Career Intelligence System

**AI-Based Career Advisor Using Logical Personality Reasoning**

> Course: Artificial Intelligence (15B17CI574) — JIIT Noida  
> Authors: Swastik Prakash (9923103283), Pawni Jain (9923103048)  
> Guide: Dr. Ayushi Pandey

---

## Overview

This project implements an **expert system** for career recommendation using **SWI-Prolog**. The entire decision-making logic — knowledge representation, backward chaining inference, scoring, and explainable reasoning — runs in Prolog. A web-based interface is served directly by Prolog's built-in HTTP server.

## AI Concepts Demonstrated

| Concept | Implementation |
|---|---|
| **Knowledge Representation** | Career rules as Horn clauses in `knowledge_base.pl` |
| **Backward Chaining** | Prolog's native resolution — `career(X)` triggers rule evaluation |
| **Expert System** | 15 personality traits → 15 career recommendations with scoring |
| **Explainable AI (XAI)** | `explanation_module.pl` generates human-readable reasoning |
| **Partial Matching** | `score_career/2` counts satisfied traits for ranking |

## Prerequisites

- **SWI-Prolog** (version 8.0 or later)  
  Download: [https://www.swi-prolog.org/Download.html](https://www.swi-prolog.org/Download.html)

## Quick Start

### Web Interface (Recommended)

```bash
cd career_advisor
swipl career_advisor.pl
```

Open your browser to **http://localhost:8080**. That's it.

### CLI Demo (No Browser Needed)

```bash
cd career_advisor
swipl demo_test.pl
```

This runs 4 test cases and prints results to the terminal.

## Project Structure

```
career_advisor/
├── career_advisor.pl      ← HTTP server + API routes (main entry point)
├── knowledge_base.pl      ← 15 career rules as Horn clauses + metadata
├── question_module.pl     ← Question bank + dynamic trait assertion
├── inference_engine.pl    ← Backward chaining + partial-match scoring
├── explanation_module.pl  ← XAI: human-readable reasoning output
├── frontend.html          ← Web UI (served by Prolog)
├── demo_test.pl           ← CLI demo script for presentations
└── README.md              ← This file
```

## How It Works

1. **User answers 15 yes/no questions** (one per personality trait)
2. Selected traits are **asserted as Prolog facts**: `has_trait(analytical).`
3. The **inference engine** uses backward chaining:
   - `career(data_scientist)` triggers its Horn clause
   - Prolog checks if all required `has_trait/1` facts exist
   - If all match → career is an exact match
4. **Scoring** counts partial matches for ranking
5. **Explanation module** generates human-readable reasoning for each result

### Example Inference Trace

```prolog
?- assert(has_trait(analytical)),
   assert(has_trait(enjoys_math)),
   assert(has_trait(detail_oriented)),
   assert(has_trait(problem_solver)).

?- career(data_scientist).
true.    % All 4 required traits satisfied!

?- career(entrepreneur).
false.   % Missing: leadership, risk_taker, creative, etc.

?- rank_careers(R).
R = [4-data_scientist, 4-software_engineer, 4-researcher, ...].
```

## API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Serves the web UI |
| GET | `/api/questions` | Returns all 15 questions as JSON |
| POST | `/api/analyze` | Accepts `{traits: [...]}`, returns ranked careers |
| GET | `/api/reset` | Clears all asserted traits |

## Key Talking Points for Presentation

1. **"The entire decision-making happens in Prolog, not JavaScript"** — JS is only the UI shell
2. **"This is symbolic AI — explainable by design, no black box"** — every recommendation has a logical proof
3. **"Backward chaining means Prolog works backwards from the goal"** — it tries to prove `career(X)` by checking trait prerequisites
4. **"Every recommendation has a logical proof trace"** — use `?- trace, career(data_scientist).` to show step-by-step resolution

## License

Academic project — JIIT Noida, 2026.
