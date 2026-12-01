# design

Design review for web pages and apps.

**`/design:unslop-design`** — Audits a page for the tells of AI-generated design and fixes them: bright gradients, emoji used as icons, Inter, too many cards, left-border status stripes, scattered radii and accent colors, and wordy copy. Runs as an approve-each-finding list or fixes everything directly, screenshots before and after, and publishes a before/after viewer.

Bundled:

- `compare/template.html` — before/after viewer with slider, side-by-side, and flip modes. Reads `shots.json` next to it.
- `scripts/shoot.sh` — headless Chrome screenshot on a throwaway profile, with an optional script to click into a state first.
