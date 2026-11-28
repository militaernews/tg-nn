# History preservation

The Newsmix web app in `mix/` was moved from `PXNX/mix-sv` with `git subtree add`, so every commit
from that repository remains part of this repository's history.

- Source repository: `https://github.com/PXNX/mix-sv` (now archived)
- Commit count preserved: 45
- Prefix in this repository: `mix/`
- Last source commit before the move: `4cb37a2`

Verification: for each commit in the source repository, `git merge-base --is-ancestor <sha> HEAD`
succeeds in this repository; zero commits were missing.
