# Changelog

The format is loosely based on [Keep a Changelog](https://keepachangelog.com/).

## 2026-09-24 — Editor, OS-Blätter, pdf4tcllib-Fonts

**Affected:** App, `windows.csd`, rendering via `docir::tilepdf`.

### Fixed

- **`app/csd_editor.tcl`** — `package require Tk 8.6-` (Tcl 9). PDF-Export
  ruft `csd_to_pdf.tcl --outdir out/pdf` mit vollem Dateipfad auf (vorher
  Positionsargument `$outDir` und `make_cheatsheets.tcl` in der Meldung).
  HTML ebenso `--outdir`. Dialoge mit `-parent .`. Laden über `csdload`.
- **`csdata/csd/windows.csd`** — war Markdown (`invalid command name "|"`),
  jetzt CSD (Windows/Outlook/Excel/Teams neben `windows-11.csd`).

### Changed

- **`app/csd_to_pdf.tcl`** — `--theme light|dark`, `--lang`, `pdf4tcl 0.9`.
  Optionen gehen an `cheatsheet::fromDict`.
- **`docir::tilepdf`** — Fonts über `pdf4tcllib::fonts::init -cid 1`, Text
  über `unicode::safeText`. Tagged PDF (`-lang de-DE`), Metadaten, Bookmarks.
  Ohne pdf4tcllib bleibt der alte TTF-Pfad.

### Unaffected

- CSD-Format, HTML-Themes, `auto/`-Sync. `cheatsheet` bleibt Adapter 0.1.

## 2026-05-14 — License unification under the Tcl License

**Affected:** documentation only, no code changes.

### Added

- **`LICENSE.tcl`** — the standard Tcl License terms (BSD-style
  permissive license, identical to the text at
  `tcl-lang.org/software/tcltk/license.html`). Provides the legal basis
  for distributing all cheatsheet content (both the handcrafted files
  under `csdata/csd/` and the auto-generated files under `auto/`).

### Changed

- **`LICENSE-CONTENT.txt`** — fully revised. All cheatsheet content
  is now distributed under the **Tcl License** (previously CC BY 4.0
  for `csdata/csd/`, unspecified for `auto/`). Rationale: all
  cheatsheets draw on Tcl/Tk terminology and wording from the official
  documentation; a single Tcl-consistent license avoids mixed-license
  complexity and matches the expectations of the Tcl community.
- **`README.md`** — license table simplified to three entries:
  code (MIT), cheatsheet content (Tcl License), code examples (CC0).

### Unaffected

- Code under `app/` and `lib/` remains under **MIT** (see `LICENSE`).
- Tcl/Tk code examples within cheatsheets remain under **CC0 1.0**
  (public domain, free to use without attribution).

## 2026-05-13 — Convergence on the docir tile renderer (adapter refactor)

**Affected:** no public API break. `cheatsheet::fromDict`, `fromDicts`,
`getStyle`, `setStyle`, and `_sectionHeight` keep their signatures.
`app/csd_to_pdf.tcl` and `app/measure_csd_height.tcl` need no changes.
`app/csd_to_html.tcl` gains new options (`--theme`, `--columns`) with
backward-compatible defaults.

### Changed

- **`lib/tm/cheatsheet-0.1.tm`** — reduced from **543 → 84 lines**
  (-459). The rendering stack now lives in
  `docir/lib/tm/docir/tilepdf-0.1.tm`.
- **`app/csd_to_html.tcl`** — analogous adapter refactor,
  **481 → 190 lines** (-291). The HTML renderer, CSS, and column-split
  logic moved to `docir::tilehtml-0.1.tm`. New CLI options:
  - `--theme NAME` (light / dark / auto / solarized / sepia)
  - `--columns N`  (1–4)
  - `--outdir DIR`

### Added (in docir, transferred from cheatsheets)

- **`docir::csdSource 0.1`** — new module. Converts a CSD dict into
  a sheets list. Public API: `docir::csd::toSheet`,
  `docir::csd::toSheets`.
- **`docir::tilepdf::renderSheets`** — alternative public API alongside
  `render`. Accepts a prepared sheets list instead of a DocIR stream.
- **`docir::tilehtml::renderSheets`** and **`docir::tilemd::renderSheets`**
  — analogous to tilepdf, for symmetry across all three tile sinks.
- **Brought from cheatsheets into `docir::tilepdf`:**
  - Pagination fix (`_renderSection` with `upvar`, per-item column
    splitting, removed the `max_iter` spinning loop).
  - Unicode font pipeline (`_setupFonts`, `_tryLoadFont`,
    `_fontProblem`, the `F` array, `Style(fontMode)`
    strict / warn / silent).

### Removed

- Constants `C`, `F`, `COL`, `Style` from `cheatsheet-0.1.tm` — now
  centralized in `docir::tilepdf`. `cheatsheet::setStyle` now writes
  to `::docir::tilepdf::Style`.
- HTML renderer code from `csd_to_html.tcl` (`section_height`,
  `split_columns`, `html_table`, `html_code`, `html_hint`, `html_list`,
  `render_section_html`, `csd_to_html`, `css`) — replaced by
  `docir::tilehtml::renderSheets`. `generate_index_html` stays
  (cheatsheets-specific).

### Consumers

`app/csd_to_pdf.tcl`, `app/measure_csd_height.tcl`, and
`app/csd_to_html.tcl` automatically pick up the installed modules:
`docir`, `docir::tilepdf`, `docir::tilehtml`, `docir::csdSource`.

### Benefits

- Bug fixes (pagination, fonts, themes) made in docir now apply
  automatically.
- New docir features (dark theme, additional column counts,
  code-intro and image section types, mixed-font inline markup) are
  immediately available to CSDs.
- Single rendering codebase — maintenance roughly halved.
- The docir tile family has a consistent API:
  `renderSheets sheets outFile ?opts...?` across PDF, HTML, and MD.

## 2026-05-13 — Review cleanup

Improvements from review notes and self-identified inconsistencies.

### Tools

- **`app/csd_to_pdf.tcl`** — header cleanup, `argv` handling aligned
  with `csd_to_html.tcl`: accepts single files or directories.
  Added `--outdir DIR` and `--help`.
- **`app/csd_to_html.tcl`** — now accepts directory arguments
  (`tclsh app/csd_to_html.tcl auto/` renders the whole
  auto-cheatsheet directory).

### Fixed: auto-cheatsheets with comment headers

`csd_to_html.tcl` and `csd_to_pdf.tcl` previously read `.csd` files
via `string trim` and `dict exists`, which only worked for pure data
files without comments. Auto-cheatsheets carry a `# AUTO-GENERATED`
header and failed with `Invalid CSD: missing title or sections`.

**Fix:** new loader `lib/csdload.tcl` with `csdload::load` and
`csdload::validate`. Reads the file in a safe interpreter exposing
`title`, `subtitle`, and `sections` as aliases. This supports comments,
`set` statements in the file head, and everything the old format also
allowed (it is a strict superset).

Both renderers now use the new loader. Result: 88 handcrafted +
407 auto-generated = **495 files render successfully** as HTML
(previously: 407 errors).

### Documentation

- **`docs/cheatsheets-repo-bug-reports.md`** — Bug #1 (pagination)
  and Bug #2 (Unicode fonts) marked **RESOLVED** with references to
  the 2026-05-12 changelog entries.
- **`README.md`** — added sections for `simulate_columns.tcl` and
  auto-cheatsheets.

### Repository hygiene

- **`.gitignore`** added: `out/html/` and `out/pdf/` ignored;
  `auto/` and `csdata/csd/` remain versioned.
- **`tests/smoke-test.tcl`** added: parses all `.csd` files
  (88 + 407 = 495) and renders a sample as HTML. CI-friendly exit code.

## 2026-05-12 — Pagination and Unicode font fixes (Hotfixes 1–3)

Patches motivated by stress-testing against 428 auto-generated
cheatsheets from `tcltk-manindex`.

### Fix 1: PDF pagination — long sections no longer cause empty pages

**Problem:** a cheatsheet with a section taller than one column
(e.g., `canvas` with 55 subcommands, ~964 pt against a ~600 pt column
height) caused `cheatsheet::render`'s `_col`-advance loop to spin 24
times pointlessly. Result: **13 PDF pages, 12 of them blank**.

**Fix:** `_renderSection` now takes `yVar` / `colVar` via `upvar` and
checks for remaining space before each row. If space runs out, it
starts a new column / page itself and repeats the section title as
`"<title> (cont.)"`. The 24-iteration loop in `render` is gone.

**Validation:** the new `app/simulate_columns.tcl` simulates
pagination without pdf4tcl and compares the legacy and current
behaviors. For `canvas` with one subcommands section (55 rows, 964 pt):

- Legacy:  13 pages, 12 wasted
- Current:  2 pages

### Fix 2: Unicode characters (e.g., `→`) no longer render as `?`

**Problem:** the standard PDF fonts (Helvetica, Courier) are
WinAnsi-encoded and lack U+2192 (`→`). Cheatsheets derived from
Tcl/Tk manpages frequently contain arrows in examples:

```
map {x ...} {a bb} → 1:a 2:bb
```

These appeared as `?` in the PDF.

**Fix:** `_setupFonts` (new) runs at the start of `render`. It locates
a TrueType font in typical Linux/macOS/Windows paths (DejaVu Sans,
Liberation Sans, …) and registers it via
`pdf4tcl::loadBaseTrueTypeFont` as `UniSans` / `UniSansBold` / `UniMono`.
All `setFont` calls now indirectly use `$F(prop)` / `$F(propBold)` /
`$F(mono)`. Fallback: if no TTF is found, standard fonts remain in
use — no crash, just the previous `?` behavior. Fully backward
compatible.

### Fix 3: UniSansBold crash — incomplete font registration

The first fix set `F(propBold) = UniSansBold` regardless of whether
the corresponding `pdf4tcl::loadBaseTrueTypeFont` call succeeded.
When the bold TTF was missing or rejected, `catch` swallowed the
error but `F(propBold)` still pointed at an unregistered font, and
the first `setFont 14 UniSansBold` crashed.

**Design:** introduced `cheatsheet::setStyle -fontMode strict|warn|silent`.

- **strict** (initial default): error during setup with a concrete
  reason if a TTF is missing or unloadable. Guarantees a complete
  Unicode stack or a clear failure.
- **warn**: write `cheatsheet: WARN -- <cause>` to stderr and fall
  back to standard PDF fonts slot by slot.
- **silent**: like warn but without stderr output.

**Guarantee:** `F($slot)` is set only if the corresponding font load
succeeded. On failure the initial default (Helvetica /
Helvetica-Bold / Courier) is preserved.

### Fix 4: missing CID font specification

**Root cause:** pdf4tcl separates two concepts:

- **Base font** (`loadBaseTrueTypeFont`): registers the raw TTF in
  `::pdf4tcl::BFP`. Not sufficient for `setFont`.
- **Font spec** (`createFontSpecCID`): produces a font name in
  `::pdf4tcl::Fonts` from a base, making it visible to `setFont`.

The original fix called only `loadBaseTrueTypeFont`. The TTF was
known but `setFont $name` threw `font ... doesn't exist` because
`$name` was not in `::pdf4tcl::Fonts`. Strict mode raised no setup
error because the base load succeeded — the failure happened later
during `setFont`.

**Fix:** `_tryLoadFont` performs both steps:

```tcl
::pdf4tcl::loadBaseTrueTypeFont ${name}Base   $ttfPath
::pdf4tcl::createFontSpecCID    ${name}Base   $name
```

Both steps share the strict / warn / silent error path. On failure
the initial defaults (Helvetica / Courier) remain in `F`.

**Verification:** mock test shows after setup:

```
::pdf4tcl::Fonts = UniSans UniSansBold UniMono
setFont UniSans     → OK
setFont UniSansBold → OK
setFont UniMono     → OK
```

### New auto-generated cheatsheets in `auto/`

Produced by `tcltk-manindex/tools/sync-to-cheatsheets.tcl` from
TIP-700 Markdown manpages.

**428 Tcl/Tk manpages indexed** — 240 command manpages (`.n`) plus
196 C-API manpages (`.3`). Of those, **21 are already maintained as
manual cheatsheets** in `csdata/csd/` and were skipped. Result:
**407 new auto-cheatsheets in `auto/`**.

Contents of each auto-cheatsheet:

- Title and subtitle (from the NAME description)
- Synopsis (with TIP-700 spans when present, otherwise a code-block
  fallback)
- Subcommands (chunked into max 25 rows per section)
- Span-class statistics
- See also (from the SEE ALSO section)
- Examples (preserving multi-line content)

Each auto-file carries this banner:

```
# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Source: TIP-700 manpages → SQLite index → .csd
# To maintain manually, copy this file to csdata/csd/<name>.csd
```

Index: `auto/INDEX.md` lists all 407 with links.

### New tool: `app/simulate_columns.tcl`

Simulates `_renderSection` without pdf4tcl. For a given `.csd`, prints:

- Section title, type, row count, estimated height
- Page count with the legacy render logic (24-iter spinning)
- Page count with the current logic (with splitting)

```bash
tclsh app/simulate_columns.tcl path/to/file.csd
```

Useful for checking which cheatsheets produced wasted pages under
the legacy renderer and whether the fix takes effect.

### Files changed

```
lib/tm/cheatsheet-0.1.tm  (Fix 1 + Fix 2)
app/simulate_columns.tcl  (new, diagnostic tool)
docs/cheatsheets-repo-bug-reports.md  (new, original report)
auto/*.csd                (new, 407 files)
auto/INDEX.md             (new)
```

### Unchanged

- All 88 handcrafted cheatsheets in `csdata/csd/`
- `app/csd_editor.tcl`, `csd_migrate.tcl`, `csd_to_html.tcl`,
  `csd_to_pdf.tcl`, `measure_csd_height.tcl`
- HTML renderer (CSS handles pagination already)
