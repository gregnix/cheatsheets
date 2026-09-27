# cheatsheets

Tools and data for generating Tcl/Tk cheat sheets from `.csd` source
files. Output formats: PDF, HTML, and Markdown.

## Overview

This repository is an **adapter on top of [docir](../docir/)**. The
CSD format definition, data corpus, command-line tools, and GUI editor
live here; the actual rendering code lives in docir's tile-renderer
family (`docir::tilepdf`, `docir::tilehtml`, `docir::tilemd`).

```
.csd file
  │
  ▼   csdload::load              (CSD reader, local lib/csdload.tcl)
  │
  ▼   docir::csd::toSheets       (CSD → Sheets, in docir)
  │
  ├─► docir::tilepdf::renderSheets  → PDF
  ├─► docir::tilehtml::renderSheets → HTML
  └─► docir::tilemd::renderSheets   → Markdown
```

The `cheatsheet` library (`lib/tm/cheatsheet-0.1.tm`) is now an 84-line
adapter. Bug fixes and features added to docir's tile renderers (light/
dark themes, 1–4 column HTML output, code-intro and image section types,
mixed-font inline markup) automatically apply here.

## Output Formats

| Script | Output | Renderer |
|--------|--------|----------|
| `app/csd_to_pdf.tcl`  | PDF (2-column) | `docir::tilepdf` via cheatsheet adapter |
| `app/csd_to_html.tcl` | HTML (1–4 columns, themes) | `docir::tilehtml` |

`csd_to_html.tcl` accepts theme and column options:

```bash
tclsh app/csd_to_html.tcl --theme dark pack.csd
tclsh app/csd_to_html.tcl --theme solarized --columns 3 auto/
```

Available themes: `light` (default), `dark`, `auto`, `solarized`, `sepia`.

## GUI Editor

```bash
wish app/csd_editor.tcl                       # new document
wish app/csd_editor.tcl csdata/csd/pack.csd   # open existing file
```

Features: create / delete / reorder sections, all four section types
(table / code / hint / list), monospace default per section, direct
HTML / PDF export from the GUI.

## Quickstart

```bash
# HTML for all .csd files                 (output: out/html/)
tclsh app/csd_to_html.tcl

# HTML for a single file
tclsh app/csd_to_html.tcl pack.csd

# PDF for all .csd files                  (output: out/pdf/)
tclsh app/csd_to_pdf.tcl
tclsh app/csd_to_pdf.tcl --theme dark pack.csd
```

## Creating a New Cheatsheet

1. Copy `csdata/csd/_TEMPLATE.csd` and rename it.
2. Fill in the content. Format reference: [`docs/csd-format.md`](docs/csd-format.md).
3. Render to HTML or PDF.

## Auxiliary Scripts

| Script | Purpose |
|--------|---------|
| `app/csd_migrate.tcl` | Migrate old-format `.csd` files to the current format |
| `app/measure_csd_height.tcl` | Analyze column distribution |
| `app/simulate_columns.tcl` | Simulate pagination without pdf4tcl (legacy vs. current renderer) |

## Auto-Generated Cheatsheets (`auto/`)

Cheatsheets derived from Tcl/Tk manpages by the sibling tool
`tcltk-manindex/tools/sync-to-cheatsheets.tcl` are placed in `auto/`.
These files are full Tcl and carry a `# AUTO-GENERATED` header.
Both renderers accept directory arguments:

```bash
tclsh app/csd_to_html.tcl auto/    # render all auto-cheatsheets as HTML
tclsh app/csd_to_pdf.tcl  auto/    # render all auto-cheatsheets as PDF
```

To edit an auto-generated cheatsheet manually, copy it to
`csdata/csd/<name>.csd` and adjust there.

## Documentation

- [`docs/csd-format.md`](docs/csd-format.md) — CSD format reference
- [`docs/cheatsheet.md`](docs/cheatsheet.md) — Renderer architecture and API
- [`docs/cheatsheets-repo-bug-reports.md`](docs/cheatsheets-repo-bug-reports.md) — Historical bug reports (resolved)

## Repository Layout

```
app/                  Command-line tools and GUI editor
auto/                 Auto-generated cheatsheets from Tcl/Tk manpages
csdata/csd/           Handcrafted cheatsheet source files
docs/                 Format reference and architecture notes
lib/                  Local CSD loader (csdload)
lib/tm/               cheatsheet adapter package
out/                  Build output (gitignored)
tests/                Smoke tests
```

## Dependencies

| Package | Required for | Source |
|---------|--------------|--------|
| `docir`             | Core rendering | [docir](../docir/) |
| `docir::tilepdf`    | PDF output     | docir |
| `docir::tilehtml`   | HTML output    | docir |
| `docir::csdSource`  | CSD → Sheets   | docir |
| `pdf4tcl` 0.9+          | PDF rendering  | [pdf4tcl](../pdf4tcl/) |
| `pdf4tcllib` 0.6        | Fonts, Unicode, tagged PDF | [pdf4tcllib](../pdf4tcllib/) |
| Tcl/Tk 8.6 or 9.x       | Runtime        | external |

## License

Multi-license:

| Component | License |
|-----------|---------|
| Code (`app/`, `lib/`) | **MIT** — see [`LICENSE`](LICENSE) |
| Cheatsheet content (`csdata/csd/`, `auto/`) | **Tcl License** (BSD-style) — see [`LICENSE.tcl`](LICENSE.tcl) |
| Tcl/Tk code examples within cheatsheets | **CC0 1.0** (Public Domain) |

All cheatsheet content (both handcrafted and auto-generated) is
distributed under the Tcl License — a permissive BSD-style license
that allows redistribution and modification provided copyright notices
are preserved. See [`LICENSE-CONTENT.txt`](LICENSE-CONTENT.txt) for
details and acknowledgments.

Copyright (c) 2025–2026 Gregor Ebbing.
