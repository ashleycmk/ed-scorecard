# ED Scorecard — ACTIVE BUILD

**This tool is exclusively for the NMG/Chad Chancellor partnership. Do not modify for general Blane Canada use. See `../blane-canada-ai-readiness/` for the general-audience version.**

**Live at:** blanecanada-ai-scorecard.netlify.app
**Stack:** Single HTML/JS/CSS file, no framework, no build step
**Supabase project:** `gfudzepvfpbguxfkodth`
**Channel:** Chad/NMG partnership (Next Move Group)

---

## What It Is

AI readiness scorecard for economic development professionals. 12 scored questions across 4 categories, results page with tier placement, category breakdown, weakest area callout, tier-specific baby steps, and a Cal.com discovery call CTA.

## Files

```
ed-scorecard/
├── README.md              <- This file
├── index.html             <- The entire app (1,400+ lines, HTML/CSS/JS)
├── supabase-setup.sql     <- Table schema for ed_scorecard_responses
└── .git/                  <- Git repo (auto-deploys to Netlify on push)
```

## Architecture

All code is in `index.html`. Structure:
- CSS: Lines 1-530 (styles, responsive layout)
- HTML: Lines 530-686 (4 screens: welcome, question, results + footer)
- JS: Lines 687-1429
  - `CONFIG`: Supabase URL + anon key, Cal.com link
  - `QUESTIONS`: 12 scored questions + 2 unscored (org type + open question)
  - `TIERS`: 4 tiers with tier label, desc, encouragement, 3 baby steps
  - `CATEGORIES`: 4 categories with label, max points, avg benchmark, insight copy
  - `showResults()`: Scoring + rendering + tier-specific CTA personalization
  - `saveResults()`: Supabase write via REST API

## Scoring

| Category | Max Points | Questions |
|----------|------------|-----------|
| Operations & Processes | 75 | rfi, bre, board |
| Data & Systems | 25 | systems |
| Team & Culture | 85 | tools, policy, barrier |
| Strategy & Leadership | 95 | impact, leadership, finance |
| **Total** | **280** | |

Tier thresholds: AI Leader (225+), Building Momentum (155-224), Building Your Edge (85-154), Your Biggest Opportunity (0-84)

## Partner Tracking

`?ref=nmg` (or any value) is captured from the URL on page load and stored in `referral_source` on every Supabase write.

`?partner=` controls footer branding at runtime via the `PARTNERS` config object (no redeploy needed per partner). Supported values: `nmg`, `chad` (both show Next Move Group), `aha` (AHA Creative), `linkedin` (hides the partner line). Default (no param) shows Next Move Group. Adding a new partner = one line in the PARTNERS object + redeploy.

## Deployment

Edit index.html, commit, push to git. Netlify auto-deploys. No build step. No npm install.

```bash
git add index.html
git commit -m "update: [description]"
git push
```

## Supabase

Table: `ed_scorecard_responses`
Fields: id, created_at, name, email, organization, org_type, total_score, tier, category_scores (jsonb), answers (jsonb), open_question, referral_source, completed_at

RLS: anon INSERT allowed (public scorecard). Authenticated SELECT allowed (Ashley reads data).

## Data Exports

Query via Supabase dashboard (project `gfudzepvfpbguxfkodth`) or via REST API with service role key.
