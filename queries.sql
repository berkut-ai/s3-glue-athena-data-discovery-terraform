-- ============================================================================
-- NOTE: The queries in this file are refined, production-friendlier versions
-- compared to the ad-hoc queries shown in the article screenshots.
--
-- Improvements over the article screenshots:
--   1. Explicit partition pruning (year, month, day) to reduce scanned data.
--   2. Explicit column projection instead of SELECT * (better cost control).
--   3. Clear separation between single-partition checks and cross-partition
--      schema-drift reproduction.
-- ============================================================================

-- 1. Base schema check (Day 16 only)
SELECT
  request_id,
  timestamp,
  model_version,
  latency_ms,
  prediction,
  status
FROM "s3-query-demo-db"."ml_inference_logs"
WHERE year = '2026'
  AND month = '12'
  AND day = '16'
LIMIT 10;

-- 2. Backward-compatible schema drift check (Day 16 & Day 17)
SELECT DISTINCT
  day,
  user_tier
FROM "s3-query-demo-db"."ml_inference_logs"
WHERE year = '2026'
  AND month = '12'
  AND day IN ('16', '17')
ORDER BY day, user_tier;

-- 3. Isolated single-partition check (Day 18 only)
SELECT
  request_id,
  timestamp,
  model_version,
  latency_ms,
  prediction,
  status
FROM "s3-query-demo-db"."ml_inference_logs"
WHERE year = '2026'
  AND month = '12'
  AND day = '18'
LIMIT 10;

-- 4. Breaking schema drift reproduction (Day 16–18)
SELECT
  day,
  count(*) AS records_count
FROM "s3-query-demo-db"."ml_inference_logs"
WHERE year = '2026'
  AND month = '12'
  AND day IN ('16', '17', '18')
GROUP BY day
ORDER BY day;
