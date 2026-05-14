# Cheatsheet Data Format (.csd)

**Adapter package:** `cheatsheet 0.1` (`lib/tm/cheatsheet-0.1.tm`),
which forwards to `docir::csdSource` and the docir tile renderers.

A `.csd` file is a plain Tcl dict describing one cheat sheet page.
Layout and rendering are handled by docir (`docir::tilepdf`,
`docir::tilehtml`, `docir::tilemd`) via the cheatsheet adapter or
by calling the docir APIs directly — the `.csd` file contains only
data.

The file is read by `csdload::load` (in a safe Tcl interpreter), so
comments and `set` statements in the file head are allowed. No
`package require` and no procedure calls in the file body.

---

## File Structure

```
title    "Title shown in the page header"
subtitle "Subtitle shown below the title"
sections {
    { ...section... }
    { ...section... }
}
```

---

## Section Format

```
{title "Heading"  type table|code|hint|list  content { ... }}
```

Optional `mono` key for `table` sections — default monospace flag
for all rows (default: 0):

```
{title "Commands"  type table  mono 1  content { ... }}
```

---

## Section Types

### type table

Two-column layout: label (bold, grey) left, value right.

```
{title "string"  type table  mono 1  content {
    {{length}      {string length $s}}
    {{index}       {string index $s 0}}
    {{range}       {string range $s 2 end}}
    {{is alnum}    {string is alnum $s}  0}
}}
```

Each row is a Tcl list wrapped in outer `{...}`:

```
{{label}  {value text}  ?mono?}
```

| Field | Description |
|-------|-------------|
| `{label}` | Identifier in braces. Multi-word labels work directly: `{do not mix}` — no double braces needed. |
| `{value}` | Description or code snippet, always brace-quoted. |
| `mono` | Optional override: `1` = Courier, `0` = Helvetica. Omit to use section default. |

Empty label `{}` creates a visual spacer row.

### type code

Monospace code block, one entry per line:

```
{title "Example"  type code  content {
    {package require pdf4tcl 0.9.4.25}
    {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
    ""
    {$pdf startPage}
    {$pdf write -file out.pdf}
}}
```

Use `""` for a blank separator line.

**Important:** Each line must be one complete Tcl command.
Backslash line continuation (`\`) does **not** work in CSD
code sections — join continuation lines into one:

```
# WRONG — \ closes the brace early
{$ctx gradient_linear g 0 0 400 0 \}
{    {{0 1 0 0 1} {1 0 0 1 1}}}

# CORRECT — one line
{$ctx gradient_linear g 0 0 400 0 {{0 1 0 0 1} {1 0 0 1 1}}}
```

### type hint

Highlighted note (yellow-grey background):

```
{title "Note"  type hint  content {
    {Always set -orient true when creating the PDF object.}
    {Call update idletasks before canvas export.}
}}
```

### type list

Bullet list:

```
{title "Requirements"  type list  content {
    {Tcl/Tk 8.6 or 9.0}
    {pdf4tcl 0.9.4.25+}
    {optional: tablelist_tile}
}}
```

---

## Minimal Complete Example

```
title    "My Library -- Cheat Sheet"
subtitle "Quick reference"
sections {
    {title "Setup"  type code  content {
        {package require mylib 1.0}
        {mylib::init}
    }}
    {title "Commands"  type table  mono 1  content {
        {{open}   {mylib::open filename}}
        {{read}   {mylib::read $handle}}
        {{close}  {mylib::close $handle}}
    }}
    {title "Options"  type table  mono 0  content {
        {{-encoding}  {utf-8 (default)}}
        {{-timeout}   {seconds, 0 = no limit}}
    }}
    {title "Note"  type hint  content {
        {Always close handles after use.}
    }}
}
```

---

## Generating Output

From the project root `cheatsheets/`:

```bash
# PDF (requires pdf4tcl + lib/tm/cheatsheet-0.1.tm)
tclsh app/csd_to_pdf.tcl

# HTML (no dependencies)
tclsh app/csd_to_html.tcl

# GUI editor
wish app/csd_editor.tcl
wish app/csd_editor.tcl csdata/csd/pack.csd
```

Single file:
```bash
tclsh app/csd_to_pdf.tcl  mysheet.csd
tclsh app/csd_to_html.tcl mysheet.csd
```

---

## Migrating Old .csd Files

Old format used `"quotes"` for hint/list items and required
`{{double braces}}` for multi-word labels. Use:

```bash
tclsh app/csd_migrate.tcl           # all csdata/csd/*.csd in-place
tclsh app/csd_migrate.tcl --dry mysheet.csd  # preview only
```

Old vs new:

| Old | New |
|-----|-----|
| `{pack  {value}  1}` | `{{pack}  {value}}` (mono from section default) |
| `{{multi word}  {v}  0}` | `{{multi word}  {v}}` |
| `"hint text"` | `{hint text}` |
| `{}` (empty code line) | `""` |

---

## Layout

Sections flow left → right, top → bottom into two columns.
Breaks are inserted automatically.

Layout constants (adjust with `cheatsheet::setStyle`):

| Key | Default | Description |
|-----|---------|-------------|
| `col1_x` | 8 | Left column X (pt) |
| `col2_x` | 302 | Right column X (pt) |
| `col_w` | 284 | Column width (pt) |
| `val_off` | 85 | Value offset within column (pt) |
| `y_start` | 50 | Y after page header |
| `y_max` | 650 | Y threshold for column/page break |
| `row_h` | 12 | Minimum row height (pt) |
| `code_h` | 10 | Code line height (pt) |
| `sec_h` | 20 | Section header height (pt) |
| `sep_h` | 8 | Separator gap (pt) |

---

## Public API

The cheatsheet adapter wraps the docir pipeline. For typical use:

```tcl
package require cheatsheet 0.1

# Load a .csd file
set d [csdload::load csdata/csd/mysheet.csd]

# Single sheet → one PDF page
cheatsheet::fromDict  output.pdf $d

# Multiple sheets → one PDF (one page each)
cheatsheet::fromDicts output.pdf [list $d1 $d2 $d3]

# Render into an existing pdf4tcl object
set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]
cheatsheet::render $pdf $d
$pdf write -file output.pdf
$pdf destroy

# Adjust layout (forwarded to ::docir::tilepdf::Style)
cheatsheet::setStyle val_off 70 col_w 290
cheatsheet::fromDict output.pdf $d

# Query current layout
set style [cheatsheet::getStyle]
```

For direct docir use see [`cheatsheet.md`](cheatsheet.md).

---

## Common Mistakes

**`expected boolean value but got "..."`**  
Row missing outer braces — Tcl splits label+value into separate
list elements, so the third element is no longer `mono`:

```
# WRONG
{-side}   {top | bottom}   0

# CORRECT
{{-side}   {top | bottom}   0}
```

**`unmatched open brace` / `missing value to go with key`**  
Extra `}}` closing a section title prematurely:

```
# WRONG — second } closes the section
{title {My Section}}  type code  content {

# CORRECT
{title {My Section}  type code  content {
```

**Backslash continuation in code sections**  
`\` at end of a code line closes the brace before the backslash,
not after. Join lines instead:

```
# WRONG
{$ctx line 0 0 100 100 \}
{    -color {0 0 1} -width 2}

# CORRECT
{$ctx line 0 0 100 100 -color {0 0 1} -width 2}
```

**Unbalanced braces in code content**  
A bare `{` or `}` inside a `{...}` list element must be balanced:

```
# WRONG — unbalanced } breaks the list
{proc foo {} {return 1}}

# CORRECT — balanced
{proc foo {} {return 1}}   ;# this is actually balanced — OK
# but a lone } is not:
{if {$x > 0} {}            ;# WRONG — opening { not closed

# Workaround: use quotes or restructure
"if {$x > 0} {}"
```
