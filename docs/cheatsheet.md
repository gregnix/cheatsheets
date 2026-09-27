# Cheatsheet Generator (adapter on docir)

The `cheatsheet` package (`lib/tm/cheatsheet-0.1.tm`) renders two-column
PDF cheat sheets from `.csd` data files. Since the 2026-05-13 refactor
it is an 84-line **adapter** to docir's tile renderers — the actual
rendering logic lives in `docir::tilepdf`, `docir::tilehtml`, and
`docir::tilemd`.

The CSD data format is documented in [csd-format.md](csd-format.md).

---

## Rendering Pipeline

```
.csd file
  │
  ▼   csdload::load               (local CSD reader; reads via safe interp,
  │                                supports comments and `set` headers)
  │
  ▼   docir::csd::toSheets        (CSD → Sheets list, in docir)
  │
  ├─► docir::tilepdf::renderSheets   → PDF
  ├─► docir::tilehtml::renderSheets  → HTML
  └─► docir::tilemd::renderSheets    → Markdown
```

The `cheatsheet` package wraps `docir::csd::toSheets` +
`docir::tilepdf::renderSheets`. Direct callers may also use the docir
APIs.

---

## Invocation

### PDF

```bash
# All .csd files → out/pdf/*.pdf
tclsh app/csd_to_pdf.tcl

# Single file
tclsh app/csd_to_pdf.tcl pack.csd

# Dark theme
tclsh app/csd_to_pdf.tcl --theme dark pack.csd

# Directory
tclsh app/csd_to_pdf.tcl auto/

# Alternate output directory
tclsh app/csd_to_pdf.tcl --outdir /tmp/mypdfs
```

### HTML

```bash
# All .csd files → out/html/
tclsh app/csd_to_html.tcl

# Theme and column count
tclsh app/csd_to_html.tcl --theme dark --columns 3 pack.csd

# Whole directory with theme
tclsh app/csd_to_html.tcl --theme solarized auto/
```

Available themes: `light` (default), `dark`, `auto`, `solarized`, `sepia`.

### GUI Editor

```bash
wish app/csd_editor.tcl                       # new document
wish app/csd_editor.tcl csdata/csd/pack.csd   # open existing file
```

---

## Renderer Behavior

| Area | Behavior |
|------|----------|
| **Tables** | Label column left (bold, grey), value column right. Row height set by `_row`. Each row is a Tcl list `{{label} {value} ?mono?}` — without the outer braces the fields shift and Tcl reports `expected boolean value`. |
| **Code** | Each line in Courier 7 pt. No wrapping within a line. Backslash continuation is not supported — each line must be a complete Tcl statement. |
| **Hint** | Yellow-grey background, Helvetica. |
| **List** | Entries prefixed with `- `. |
| **Page layout** | Before each section, `_sectionHeight` estimates the section height by character count. When `y + height` exceeds the column bottom (`y_max`), a column or page break is inserted. Long sections are split across columns/pages with the title repeated as `"<title> (cont.)"`. |
| **Fonts** | `pdf4tcllib::fonts::init -cid 1` (DejaVu/Liberation on Linux, Windows, macOS). Fallback: hardcoded TTF paths, then Helvetica/Courier. Text goes through `unicode::safeText`. Tagged PDF (`-lang de-DE`), document title, outline bookmarks. |

---

## Public API (cheatsheet adapter)

```tcl
package require cheatsheet 0.1

# Render a single dict to a PDF
cheatsheet::fromDict  outfile data ?-theme light|dark? ?-lang de-DE? ?-tagged 1?

# Render a list of dicts to a multi-page PDF (bookmarks per sheet)
cheatsheet::fromDicts outfile datalist ?-theme ...?

# Get / set style overrides (forwarded to docir::tilepdf)
cheatsheet::getStyle
cheatsheet::setStyle  key val ...
```

### Style keys

`setStyle` forwards to `::docir::tilepdf::Style`. Common keys:

| Key | Default | Description |
|-----|---------|-------------|
| `fontMode` | `warn` | `strict` / `warn` / `silent` — controls behavior when Unicode TTF is unavailable. |
| `col1_x` | 8 | Left column X (pt) |
| `col2_x` | 302 | Right column X (pt) |
| `col_w` | 284 | Column width (pt) |
| `val_off` | 85 | Value offset within column (pt) |
| `y_start` | 50 | Y after page header |
| `y_max` | 650 | Y threshold for column / page break |
| `row_h` | 12 | Minimum row height (pt) |
| `code_h` | 10 | Code line height (pt) |
| `sec_h` | 20 | Section header height (pt) |
| `sep_h` | 8 | Separator gap (pt) |

---

## Direct Use of docir APIs

The adapter is thin enough that direct docir use is straightforward:

```tcl
package require docir
package require docir::csdSource
package require docir::tilepdf

set data [csdload::load mysheet.csd]
set sheets [docir::csd::toSheets [list $data]]
docir::tilepdf::renderSheets $sheets out.pdf
```

For HTML:

```tcl
package require docir::tilehtml
docir::tilehtml::renderSheets $sheets out.html \
    -theme dark -columns 2
```

For Markdown:

```tcl
package require docir::tilemd
docir::tilemd::renderSheets $sheets out.md
```

---

## Files

| Path | Role |
|------|------|
| `app/csd_to_pdf.tcl` | Build all `csdata/csd/*.csd` → `out/` |
| `app/csd_to_html.tcl` | Build all `csdata/csd/*.csd` → `out/html/` (no pdf4tcl required) |
| `app/csd_editor.tcl` | GUI editor for `.csd` files |
| `app/csd_migrate.tcl` | Migrate old `.csd` files to the current format |
| `app/measure_csd_height.tcl` | Column distribution analysis |
| `app/simulate_columns.tcl` | Pagination simulation without pdf4tcl |
| `csdata/csd/*.csd` | Handcrafted cheatsheets |
| `auto/*.csd` | Auto-generated cheatsheets from Tcl/Tk manpages |
| `lib/csdload.tcl` | Local CSD reader |
| `lib/tm/cheatsheet-0.1.tm` | Cheatsheet adapter package (84 LOC) |
| `docs/csd-format.md` | CSD format reference |
| `docs/cheatsheets-repo-bug-reports.md` | Historical bug reports (resolved) |
