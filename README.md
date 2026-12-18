# FMZBL Studio

Source for [fmzbl.com](https://fmzbl.com), the site of **FMZBL Studio**: an independent software and AI studio in Montevideo, Uruguay.

The site is plain HTML, CSS and JavaScript. Fonts are hosted locally. It needs no build step, framework or third-party scripts. It works from a static server or, for relative links, directly from `file://`.

## Art direction

The studio builds software for AI. Introduce its work and services before the individual open source projects. Keep the studio mark and wordmark static in every state. Reserve motion for navigation and product symbols. The screen typefaces are Inter Tight and IBM Plex Mono. Their licenses are bundled under `assets/fonts`.

Keep layouts and spacing clear and intentional; there is no decorative shape system in the site.

Use `assets/mark.svg` and the supplied on-coral variant. Preserve proportions. Respect reduced motion in CSS and JS.

## Pages

| Page | What it is for |
| --- | --- |
| `index.html` | Studio identity, services, selected public work and contact |
| `open-source.html` | Current open source projects and resources |
| `kaos.html` | Kaos guide to agent teams, installation, Multiverse, tools and background jobs |
| `kaos-start.html` | Kaos quick start: install, start, try it offline in three steps |
| `rebis.html` | Rebis guide to composition, numeric decisions, testing, Rust hosting and troubleshooting |
| `rebis-start.html` | Rebis quick start: install, add two numbers, check a workflow |
| `handbook.html` | Documentation handbook: overview, start here, Kaos, Rebis, commands, reference links |
| `firm.html` | Services and how the studio works, contact |
| `about.html` | Studio background, open source practice and contact |

Shared files: `style.css`, `site.js`, `assets/`, `examples/`. `health` and `health.html` are static health checks.

## Copy rules

- `FMZBL` and `FMZBL Studio` are always uppercase in text, titles, meta, alt and designs. URLs and `hello@fmzbl.com` stay lowercase.
- No exclamation marks, no AI/startup filler, no first-person singular.
- Use the product repositories to check technical claims. Describe what a host or provider controls where applicable.
- Keep the public repository self-contained. Only add content intended for public distribution.

## Content sources

- Kaos and Rebis commands and feature descriptions follow the product repositories: <https://github.com/fmzbl-studio/kaos> and <https://github.com/fmzbl-studio/rebis>. Keep `kaos.html`, `kaos-start.html`, `rebis.html`, `rebis-start.html` and `handbook.html` in step when those change.
- Kaos features: `visual`, `browser`, `telegram`. The default build includes the terminal app and hosted providers.
- Example programs are in `examples/`: `release.rebis`, `notes.rebis`, `sum.rebis`, `threshold.rebis`, `team.rebis` and `host.rs`.

## Preview locally

Requires Python 3.

```sh
preview=$(mktemp -d)
python3 ~/fmzbl/web/tools/package.py "$preview/fmzbl.zip"
python3 -m zipfile -e "$preview/fmzbl.zip" "$preview/site"
python3 -m http.server 8847 --bind 127.0.0.1 --directory "$preview/site"
```

Open <http://127.0.0.1:8847/>. Useful checks:

- <http://127.0.0.1:8847/kaos-start.html> and <http://127.0.0.1:8847/rebis-start.html>
- <http://127.0.0.1:8847/handbook.html>
- <http://127.0.0.1:8847/firm.html> and <http://127.0.0.1:8847/about.html>

The packaging tool in the identity suite builds a public ZIP from an explicit file list. It includes nine pages, examples, health checks, fonts with their licenses, the original mark and studio media. Verify the archive from a clean directory after editing the list.

## Publishing

GitHub Pages serves the repository root. `CNAME` points at `fmzbl.com`. `_config.yml` excludes the source artwork (`assets/pieces`, `assets/scans`), the tooling (`tools`) and this README from the Jekyll build. The standalone ZIP excludes the same files.

## JavaScript behaviour

`site.js` is progressive enhancement for static HTML:

- Adds in-page documentation search, a mobile contents menu and optional product-link motion.
- Displays the current time in Uruguay on the homepage.
- Wraps any unpaired code block in an exhibit and gives every code block a **Copy** button. It shows `Copied` for 1.5 seconds, with a textarea fallback and a `Select to copy` state when the clipboard is unavailable.

Without JavaScript, links and code blocks still work.

## Licence

Site content belongs to FMZBL Studio. Kaos and Rebis are published separately under the GNU AGPL v3 or later.
