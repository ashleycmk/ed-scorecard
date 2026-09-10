# ED Scorecard — ACTIVE BUILD

**This is the partner-channel build of the scorecard. Do not modify it for general Blane Canada use — see `../blane-canada-ai-readiness/` for the general-audience version.**

**Live at:** blanecanada-ai-scorecard.netlify.app
**Stack:** Single HTML/JS/CSS file, no framework, no build step
**Supabase project:** `gfudzepvfpbguxfkodth`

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
  - `CONFIG`: Supabase URL + publishable key, Cal.com link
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

## Referral and Co-branding Parameters

`?ref=` is captured from the URL on page load and stored in `referral_source` on every Supabase write, so submissions can be attributed to the channel that sent them.

`?partner=` controls footer co-branding at runtime via the `PARTNERS` config object in `index.html` (no redeploy needed to switch between values already configured there). The set of supported values lives in that object; adding a new one is a single entry plus a redeploy.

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

RLS: anon INSERT allowed (public scorecard). Authenticated SELECT allowed (owner reads data).

## Data Exports

Query via Supabase dashboard (project `gfudzepvfpbguxfkodth`) or via REST API with the service role key.
