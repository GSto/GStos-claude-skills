---
name: unslop-design
description: Audit a web page or app for AI-design tells (gradients, emoji icons, Inter, card overload, left-border status, scattered radii and accent colors, wordy copy) and fix them. Use when the user says "unslop", "this looks AI-generated", "de-slop the design", or asks for a design review of a page or artifact.
---

# Unslop Design

Review and audit web pages to remove common AI "slop" markers and produce cleaner designs.

## Principles 
1. **Less is More. Restraint is taste.** Every visual element must earn its place by serving a clear purpose. Default to simplicity.

## Workflow

1. **Find the target.** Identify the page or app files (HTML, CSS, components). If the user didn't name one, ask.
2. **Capture before.** Open the page with the Chrome DevTools MCP if it is installed, and take a screenshot. If it is not installed, or the DevTools browser is locked by another session ("browser is already running"), fall back to `scripts/shoot.sh` (see Screenshots below). Headless Chrome will not render narrower than 500px, so use DevTools `emulate` for real mobile captures, or label narrow headless shots as cropped. Copy the original page to the scratchpad before editing so the before state stays reproducible.
3. **Pick a mode.** If the request already names one, use it. Otherwise ask with `AskUserQuestion`:
   - **List and approve** — produce findings, the user approves or denies each, then fix only the approved ones.
   - **Fix it** — apply fixes for every finding directly.
4. **Audit.** Go through every anti-pattern below against both the source and the screenshot. Record each finding with file, line, and the proposed fix.
5. **Report or apply.** In list mode, present findings and wait for decisions. In fix mode, apply the changes.
6. **Capture after.** Reload the page, take a second screenshot, and compare it with the first. Also capture at least one non-default state (another tab, mode, or scenario) to confirm scripts still run. Report what changed and anything that broke.
7. **Publish a comparison.** Give the user a before/after viewer instead of describing the screenshots:
   1. Make a folder (in the project's artifacts directory if it has one, else the scratchpad) and copy `compare/template.html` from this skill's base directory into it as `index.html`. Replace its `<title>` with a short name for this comparison; the tag names the artifact and overrides any `title` passed at publish.
   2. Put matching before/after PNG pairs in `img/`, each pair the same size and the same page state.
   3. Write `shots.json` beside it: `{"title": "...", "subtitle": "...", "shots": [{"id": "desktop", "label": "Desktop", "w": 1440, "h": 1800, "before": "img/before-desktop.png", "after": "img/after-desktop.png", "note": "..."}]}`. Use `note` only for a real caveat, such as a cropped narrow shot.
   4. If an artifact-publishing tool is available, publish `index.html` with `shots.json` and every image as supporting files, then open it. Otherwise serve the folder (`python3 -m http.server`) and open it in a browser; the page `fetch`es `shots.json`, so `file://` will not work.

## Screenshots

When the DevTools MCP is unavailable, `scripts/shoot.sh <page> <out.png> <WIDTHxHEIGHT> [js]` in this skill's base directory takes a headless Chrome screenshot on a throwaway profile. The optional `js` runs after load, so a non-default state is one argument away: `'document.querySelectorAll(".tab")[1].click()'`. It works only on a local file, not a URL. A page that `fetch`es files next to it needs a local server (`python3 -m http.server`) and a URL instead. Shoot the before and after with the same size and the same `js` so the pair lines up.

## Anti-patterns

### Copy
- **Cut copy to what the user needs to act.** Every piece of text must earn its place, in the content as well as the interface: notes, tips, and explanations get the same test as labels. For each sentence, ask: if I deleted this, could the user still use the screen? If yes, delete it.
  - **No pep talk.** Cut sentences that sound wise but give no instruction: "discipline matters", "position is king", "use these as defaults, not absolutes".
  - **No numbers the user won't act on.** A raw count beside the percentage it produced, or a stat nobody makes a decision from, goes.
  - **Don't restate.** Cut text that repeats a label, legend, heading, or what the chart already shows.
  - **Don't explain standard controls.** Tabs, sliders, toggles, and buttons need no instructions.
  - **No subtitle by default.** A heading gets a description only if it would be ambiguous without one.
  - **Length caps:** labels 1–3 words; buttons a verb; helper text one short sentence, and only where a mistake is likely; no paragraphs inside a tool's interface.
  - **Plain words:** no "simply", "easily", "seamlessly", "powerful"; no "Note:" or "Tip:" prefixes; no em-dash asides.

### Icons
- Use a consistent icon library (Lucide, Heroicons, Phosphor) — do NOT mix libraries
- NEVER wrap icons in a colored rounded-square/circle container unless it is an avatar or app icon
- Avoid emojis; favor actual icons.

### Color
- Remove brightly colored gradients; replace with simpler backgrounds. Exception: hard-stop splits that encode data, such as a two-color cell for a mixed strategy.
- Do not color the left border of a card or table row to indicate status.
- Have a single primary accent color. Colors that encode data (chart series, legend categories) are not accents and stay.

### Typography
- Use fonts other than Inter.
- 2 fonts maximum 
- 3 base colors for text: heading (darkest), body (less dark), muted (gray)
- Minimum font size of 14px
- line length should be no more than 60 characters for readability 
- left-align long-form text. 
- right-align numbers in a column
- 1.5 line height for body copy, 1.1 for headings

### Layout
- Use fewer card elements and more space to separate things.
- Use a spacing scale to keep spacing consistent.
- Have a single border radius for all elements.
- group elements together to show relation (law of proximity)

### UI
- Ensure elements have proper loading and empty states.
- Write real and informative error messages.
- No glassmorphism unless explicitly requested

### Animation
- Only use animations when they are meaningful and not distracting.

### Images
- Ensure images are optimized. Be aware of filetypes and sizing

### Depth
- Shadows should all act as if they come from a single light source 
- Gradients should be darker on the bottom, and lighter on the top 
- Shadows are a tool, not a decoration. Use them to communicate hierarchy and capture attention 
- Colors can also be used to communicate depth. Lighter colors feel closer, darker colors far away 
- Use overlapping elements to communicate depth. 


Reference sites for good design taste: Linear, Vercel, Stripe, Raycast, Arc Browser, Cursor.