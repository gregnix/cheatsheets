# Historical Bug Reports

Bugs identified by stress-testing `tcltk-manindex` against 428
auto-generated `.csd` files. Both reports are **resolved** as noted
in the changelog entries for 2026-05-12 and 2026-05-13.

This document is preserved as a historical record of the issues and
their root causes.

---

## Bug #1: PDF renderer produced blank pages for long sections

**Status:** RESOLVED in `lib/tm/cheatsheet-0.1.tm`
(see changelog 2026-05-12). `_renderSection` now takes `yVar` / `colVar`
via `upvar` and splits long tables/lists across columns.
`cheatsheet::render` no longer has the 24-iteration spinning loop.
Validation: `app/simulate_columns.tcl`.

**File:** `lib/tm/cheatsheet-0.1.tm` — proc `cheatsheet::render`
**Severity:** Major — any section with more than ~30 content rows
produced 12 blank pages.

**Symptom:** a cheatsheet with a long subcommands table (for example,
`canvas` with 55 subcommands, `info` with 80, `text` with 73) rendered
as a PDF with 12+ blank pages, with the actual content appearing only
on page 13.

**Cause:** in `cheatsheet::render`:

```tcl
foreach section $sections {
    set need [_sectionHeight $section]
    for {set i 0} {$i < 24 && $y + $need > $C(y_max)} {incr i} {
        set y [_col $pdf [expr {$C(y_max)+1}] col $title $subtitle]
    }
    set y [_col $pdf $y col $title $subtitle]
    set y [_renderSection $pdf $section $y $col]
}
```

When `$need` (estimated section height) exceeds
`$C(y_max) - $C(y_start)` (available column height), the section fits
in no column. The `for` loop tried 24 times to start a new column / page;
each iteration was futile because the section never fit anywhere.
After 24 iterations it gave up and rendered anyway. Result: 12–13
blank pages.

**Reproducer:**

- Create a `.csd` with a `type table` section containing >30 rows.
- `tclsh app/csd_to_pdf.tcl mysheet.csd` → PDF with many blank pages.

**Solution A (renderer fix):** split long sections across column / page
boundaries. Specifically, `_renderSection` checks per row whether
space remains; if not, it calls `_col` itself and repeats the section
title on the next column.

**Solution B (caller side):** split long sections in the `.csd` source
into smaller sections (e.g., `Subcommands (1/3)`, `Subcommands (2/3)`,
`Subcommands (3/3)`).

`tcltk-manindex` 0.3.4 used Solution B as a workaround
(`chunkSize = 25` rows per subcommands section). Solution A is the
clean fix and was adopted in the cheatsheet renderer.

---

## Bug #2: PDF renderer showed `?` instead of Unicode characters

**Status:** RESOLVED in `lib/tm/cheatsheet-0.1.tm`
(see changelog 2026-05-12). `_setupFonts` registers Unicode TTFs
(DejaVu Sans / Mono via `loadBaseTrueTypeFont` +
`createFontSpecCID`). Default `fontMode = strict`: missing TTF
produces a clear error. `warn` / `silent` modes available for opt-in
fallback (`cheatsheet::setStyle -fontMode ...`).

**File:** `app/csd_to_pdf.tcl` — pdf4tcl setup
**Severity:** Minor — visual defect, no data loss.

**Symptom:** manpages containing Unicode characters such as `→`
(U+2192) or other non-ASCII appeared as `?` in the PDF output. The
HTML renderer (`csd_to_html.tcl`) rendered them correctly.

**Examples:**

- `apply-auto.csd`: contains `→ 1:a 2:bb 3:ccc 4:dddd` → PDF showed
  `? 1:a...`
- `abstract-auto.csd`: `→ prints` → PDF showed `? prints`

**Cause:** the standard pdf4tcl fonts (Helvetica, Courier, etc.) are
WinAnsi-encoded and do not contain U+2192. The cheatsheet renderer
needed a Unicode-capable font registered via
`pdf4tcl::createBaseTrueTypeFont` (or, in newer pdf4tcl versions, the
combined `loadBaseTrueTypeFont` + `createFontSpecCID` pipeline).

**Resolution outline:**

```tcl
# During setup (before render):
$pdf createBaseTrueTypeFont MyFont /usr/share/fonts/truetype/dejavu/DejaVuSans.ttf
# or for all pages globally:
$pdf createBaseFont -encoding utf-8 ...
```

In practice the fix used `loadBaseTrueTypeFont` plus
`createFontSpecCID` for proper integration with `setFont`. See
changelog 2026-05-12 (Fixes 3 and 4) for the full root-cause analysis.
