# unslop-design

```
/plugin marketplace add GSto/gsto-plugin-emporium-and-warehouse
/plugin install unslop-design@gsto-plugin-emporium-and-warehouse
```

**`/unslop-design:unslop-design`** — Audits a page for the tells of AI-generated design and fixes them: bright gradients, emoji used as icons, Inter, too many cards, left-border status stripes, scattered radii and accent colors, and wordy copy (subtitles under every heading, hints on obvious controls, pep-talk sentences, stats nobody acts on). Runs as an approve-each-finding list or fixes everything directly. It screenshots before and after, and checks at least one non-default state to confirm scripts still run.

It ships with a before/after viewer (slider, side by side, flip) driven by a `shots.json` file, plus `shoot.sh`, which takes headless Chrome screenshots and can click into a state first. Screenshots work best with the Chrome DevTools MCP; `shoot.sh` covers the gap without it.
