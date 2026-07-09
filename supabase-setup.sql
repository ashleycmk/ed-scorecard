-- ED Scorecard Responses Table
-- Run this in: supabase.com → project gfudzepvfpbguxfkodth → SQL Editor → New Query

CREATE TABLE IF NOT EXISTS ed_scorecard_responses (
  id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at      timestamptz DEFAULT now(),
  name            text NOT NULL,
  email           text NOT NULL,
  organization    text NOT NULL,
  org_type        text,
  total_score     integer NOT NULL,
  tier            text NOT NULL,
  category_scores jsonb,
  answers         jsonb,
  open_question   text,
  referral_source text,
  completed_at    timestamptz
);

-- Index for email lookups (follow-up, dedup)
CREATE INDEX IF NOT EXISTS idx_ed_scorecard_email ON ed_scorecard_responses (email);

-- Index for tier reporting (how many in each tier)
CREATE INDEX IF NOT EXISTS idx_ed_scorecard_tier ON ed_scorecard_responses (tier);

-- Index for referral source reporting (NMG attribution tracking)
CREATE INDEX IF NOT EXISTS idx_ed_scorecard_referral ON ed_scorecard_responses (referral_source);

-- Allow anonymous inserts (public scorecard — no login required)
ALTER TABLE ed_scorecard_responses ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public inserts" ON ed_scorecard_responses
  FOR INSERT TO anon WITH CHECK (true);

-- Ashley can read all responses (service role has full access automatically)
CREATE POLICY "Allow authenticated reads" ON ed_scorecard_responses
  FOR SELECT TO authenticated USING (true);
