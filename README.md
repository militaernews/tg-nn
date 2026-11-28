<p align="center">
  <img src="brand/logo.png" alt="Newsmix logo" width="160" height="160">
</p>

# tg-nn: Newsmix

Newsmix follows news channels from all over the world, translates every report into German and sorts
it into channels by region and topic.

- `bot/collector/`: collector accounts follow the source channels and forward every new post, albums
  kept together, to a backup channel.
- `bot/processor/`: picks the posts up from there, strips promo lines and source bloat, translates
  them and routes each one to its regional or topic channel (an LLM picks the region).
- `brand/`: logo and social image, made with the
  [militaernews/tools](https://github.com/militaernews/tools) brand generator.

## Sources

The collector's source list lives in `tools/sources.json` and `tools/sources.yaml`; `tools/genjson.py`
turns them into SQL for the `sources` table. Production sources are stored in the real Postgres
database: on `nyx@mn`, `~/projects/tg-nn/.env` already sets `DATABASE_URL` to the `nn-db` quadlet on
the `pgnet` network (`host: nn-db:5432`, database `nn`). That `.env` is git-ignored — never commit
connection strings or tokens. `compose.yaml` only provides a local Postgres for development.

## mix (Newsmix web app)

`mix/` is the Newsmix web app, moved here from `PXNX/mix-sv` with its full commit history (see
`HISTORY.md`). Its own environment variables (`DATABASE_URL`, `GOOGLE_CLIENT_ID`,
`GOOGLE_CLIENT_SECRET`, `GOOGLE_REDIRECT_URI`) are read from the environment at runtime; keep them
in the deployment environment, not in Git.

## Brand sources

`brand/` holds the generated logo/social images plus the GIMP masters (`*.xcf`) and `nyxnews.csv`
from the original artwork. The PNG/SVG files are the web assets; the XCF files are masters.

## Citation network

The Newsmix web app (`mix/`) has a `/network` page: a bubble chart of channels where links mean one
channel mentioned another in a collected post. Bubble size follows a toggle (times cited, times
citing, post count, rating); click a bubble to open its channel page.

The data lives in two materialized views in the shared `nn` database, defined in
`mix/drizzle/0001_citation_graph.sql`. Refresh them after new posts arrive:

```sh
REFRESH MATERIALIZED VIEW CONCURRENTLY citation_edges;
REFRESH MATERIALIZED VIEW CONCURRENTLY channel_stats;
```
