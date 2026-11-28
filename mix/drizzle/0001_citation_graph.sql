-- Citation graph for the Newsmix channel network view.
-- A citation is a link to another known source channel inside a post.
-- Self-links (channel footers) are excluded. Refresh with:
--   REFRESH MATERIALIZED VIEW CONCURRENTLY citation_edges;
--   REFRESH MATERIALIZED VIEW CONCURRENTLY channel_stats;

CREATE MATERIALIZED VIEW IF NOT EXISTS citation_edges AS
WITH mentions AS (
	SELECT
		p.source_channel_id AS citing_id,
		lower((match.match)[1]) AS cited_username
	FROM posts p
	CROSS JOIN LATERAL regexp_matches(p.message_text, 't[.]me/([A-Za-z0-9_]{2,})', 'g') AS match(match)
	WHERE p.message_text IS NOT NULL
)
SELECT
	mentions.citing_id,
	sources.channel_id AS cited_id,
	count(*)::integer AS weight
FROM mentions
JOIN sources ON lower(sources.username) = mentions.cited_username
WHERE sources.channel_id <> mentions.citing_id
GROUP BY mentions.citing_id, sources.channel_id;

CREATE UNIQUE INDEX IF NOT EXISTS citation_edges_pair ON citation_edges (citing_id, cited_id);

CREATE MATERIALIZED VIEW IF NOT EXISTS channel_stats AS
SELECT
	source_channel_id AS channel_id,
	count(*)::integer AS posts
FROM posts
GROUP BY source_channel_id;

CREATE UNIQUE INDEX IF NOT EXISTS channel_stats_channel ON channel_stats (channel_id);
