# Changelog

## [0.1.0] - 2026-12-23

- Updated the handbook, language reference, downloads and examples for Fresco Script 0.2.0. The standalone CLI runs scripts and workflows with one command. The guide covers explicit prompts, raw text and offline workflows embedded in Scheme.

### Added

- Comprehensive long-form the Fresco Script documentation covering standalone Fresco Script, standard library, `fresco-script` CLI and REPL, OS host, the included typed AI workflow engine, type/category/cost checking, `.fsct` workflows, typed `(ai-types ...)` regions in `.fsct`, the ModelHost host contract, memory and context, cookbook examples, Fresco integration and Rust embedding.
- Typed AI checking surfaced across the Fresco Script documentation: `fresco-script --typecheck FILE` for `.fsct` files, standalone AI workflows and embedded `(ai-types ...)` regions, `(ai/typecheck value)`, the `std/ai` wrappers and `ai-types` macro, and Rust `fresco_script::ai` re-exports of the type, category and cost checker and `ai_regions`.
- Standalone Fresco Script CLI `fresco-script` documented across the product repositories, with the `install/fresco-script.sh` installer and `fresco-script` release artifact names.
- New the versions guide guide covering Semantic Versioning, the 0.1.0 first releases, update instructions, stable/prerelease channels, checked release artifacts and documentation compatibility.
- Version notes and release, changelog and `VERSION` links in the product repositories and open-source page.
- Fresco documentation for computer control, storage cleanup, bundled knowledge, configuration scripts, Rust-only testing/QA/evals, current plugin projects, modules and versioning, and standalone Fresco Script modules, OS host and versioning.

### Changed

- Consolidated the standalone workflow language into Fresco Script as its typed AI workflow layer, with sources `.fsct`, embedded `ai-types` regions in `.fsct`, `fresco-script --typecheck`, `std/ai`, the included `engine/` and the public `fresco_script::ai` API.
- Open-source page now lists Fresco and Fresco Script only, with matching navigation, versions, handbook, quick-start, services and about content.
- Fresco Script docs updated for 28 pure std modules (adding `std/regex`, `std/csv`, `std/statistics`), Fresco Script language additions, and the refactored `src/cli/`, `src/os_host/` and `src/ai_regions.rs` architecture.
- Fresco Script page restructured into standalone-first sections with the Fresco Script orchestration-star logo animation and responsive mobile tables.
- Example workflow files renamed to `.fsct` and the Rust host example updated to `fresco_script::ai`.
- Spanish translation keys in `site.js` cleaned of stale standalone workflow entries and `node --check` verified.

- Product documentation pages moved from the public website to `docs/website/` in the Fresco and Fresco Script repositories; website navigation now links to the repository docs.
### Removed

- Standalone workflow language pages, install script, logo asset, sitemap entries and product terminology removed from the website and manual.
- Non-public planning language, development status notes, personal filesystem paths and company operational details removed from public pages and docs.
- All em dashes from site source, docs and install scripts.

First public release of the FMZBL Studio site (fmzbl.com), covering Fresco,
Fresco Script, the Fresco plugin catalog and the studio handbook.

### Updated

- Version references for Fresco and Fresco Script aligned to their `0.1.0` first public releases.
