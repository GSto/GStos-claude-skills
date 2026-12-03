# gsto

Workflow tools for working with Claude Code, plus design review for web pages and apps.

**`/gsto:scout`** — Research and present options before any plan or implementation. At the start of a non-trivial task — a design decision, a new feature, a tool choice, a piece of writing — it goes and finds out how the thing is actually done, then comes back with 2–4 real options, the concrete tradeoff for each, anything surprising it turned up, the questions it needs answered, and a recommendation with a confidence level. It does not plan or implement until you've picked an option.

It exists to interrupt the instinct to start issuing instructions before anyone has checked how the problem is usually solved.

**`/gsto:unslop-design`** — Audits a page for the tells of AI-generated design and fixes them: bright gradients, emoji used as icons, Inter, too many cards, left-border status stripes, scattered radii and accent colors, and wordy copy (subtitles under every heading, hints on obvious controls, pep-talk sentences, stats nobody acts on). Runs as an approve-each-finding list or fixes everything directly. It screenshots before and after, and checks at least one non-default state to confirm scripts still run.

It ships with a before/after viewer (slider, side by side, flip) driven by a `shots.json` file, plus `shoot.sh`, which takes headless Chrome screenshots and can click into a state first. Screenshots work best with the Chrome DevTools MCP; `shoot.sh` covers the gap without it.
