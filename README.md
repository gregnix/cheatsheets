# Cheatsheet App

Cheat Sheets aus `.csd`-Quelldateien in `csdata/csd/` erzeugen.

## Architektur (seit 2026-05-13)

Cheatsheets ist seit Mai 2026 ein **Adapter-Repo zu docir**. Format-
Definition (CSD-Syntax), Datenkorpus (495 CSDs), Werkzeuge und CLI
leben hier; der Renderer-Code wohnt in [docir](../docir/).

```
.csd file
  |
  v   csdload::load           (CSD-Reader, lokales lib/csdload.tcl)
  |
  v   docir::csd::toSheets    (CSD -> Sheets, docir/lib/tm/docir/csdSource-0.1.tm)
  |
  +-> docir::tilepdf::renderSheets   -> PDF
  +-> docir::tilehtml::renderSheets  -> HTML
  +-> docir::tilemd::renderSheets    -> Tile-MD
```

Die `cheatsheet`-Library (`lib/tm/cheatsheet-0.1.tm`) ist nur noch ein
84-LOC-Adapter; der PDF-Renderer ist `docir::tilepdf` (mit Pagination-Fix,
Unicode-Fonts und Themes). `csd_to_html.tcl` ruft `docir::tilehtml`,
`csd_to_pdf.tcl` ruft die `cheatsheet`-Wrapper-API die wiederum
`docir::tilepdf` ruft.

**Vorteil:** Bugfixes/Features in docir's Tile-Renderer-Family (light/dark
Themes, 1-4 Spalten in HTML, code-intro und image Section-Typen, Mixed-
Font-Inline-Markup) sind automatisch hier verfuegbar.

## Ausgabeformate

| Skript | Ausgabe | Renderer |
|--------|---------|----------|
| `csd_to_pdf.tcl`  | PDF (2-spaltig) | docir::tilepdf via cheatsheet |
| `csd_to_html.tcl` | HTML (1-4 Spalten, Themes) | docir::tilehtml |

`csd_to_html.tcl` kennt jetzt zusaetzliche Optionen:

```bash
tclsh app/csd_to_html.tcl --theme dark pack.csd
tclsh app/csd_to_html.tcl --theme solarized --columns 3 auto/
```

Themes: `light` (default), `dark`, `auto`, `solarized`, `sepia`.

## GUI

```bash
wish app/csd_editor.tcl           # neues Dokument
wish app/csd_editor.tcl csdata/csd/pack.csd  # vorhandene Datei öffnen
```

Funktionen: Section anlegen/löschen/verschieben, alle 4 Typen (table/code/hint/list),
mono-Default pro Section, HTML/PDF direkt aus der GUI erzeugen.

## Quickstart

```bash
# HTML für alle .csd  (Ausgabe: out/html/)
tclsh app/csd_to_html.tcl

# HTML für eine Datei
tclsh app/csd_to_html.tcl pack.csd

# PDF für alle .csd  (Ausgabe: out/)
tclsh app/csd_to_pdf.tcl
```

## Neues Cheatsheet

1. `csdata/csd/_TEMPLATE.csd` kopieren und umbenennen
2. Inhalt eintragen — Format: [`../docs/csd-format.md`](../docs/csd-format.md)
3. HTML oder PDF generieren

## Hilfsskripte

| Skript | Funktion |
|--------|----------|
| `csd_migrate.tcl` | Alte .csd auf neues Format migrieren |
| `measure_csd_height.tcl` | Spaltenverteilung analysieren |
| `simulate_columns.tcl` | Pagination ohne pdf4tcl simulieren (ALT-Renderer vs. NEU) |

## Auto-generierte Cheatsheets (`auto/`)

Wenn ein Tool wie `tcltk-manindex/tools/sync-to-cheatsheets.tcl` Auto-Cheatsheets
aus Manpages ableitet, landen sie in `auto/`. Diese Dateien sind komplettes Tcl
und enthalten oft einen Kommentar-Header (`# AUTO-GENERATED`). Beide Renderer
(`csd_to_html.tcl`, `csd_to_pdf.tcl`) erkennen Verzeichnisse als Argument:

```bash
tclsh app/csd_to_html.tcl auto/             # alle Auto-Cheatsheets als HTML
tclsh app/csd_to_pdf.tcl  auto/             # ... oder als PDF
```

## Dokumentation

- [`../docs/csd-format.md`](../docs/csd-format.md) — CSD-Format Referenz
- [`../docs/cheatsheet.md`](../docs/cheatsheet.md) — Renderer, Changelog

## Lizenz

Dual-License (analog zum [tcltk-glossary](../tcltk-glossary/)):

| Teil | Lizenz |
|------|--------|
| Code (`app/*.tcl`, Renderer, Helper) | **MIT** — siehe [`LICENSE`](LICENSE) |
| Cheatsheet-Inhalte (`csdata/csd/*.csd`, HTML/PDF-Renderings) | **CC BY 4.0** — siehe [`LICENSE-CONTENT.txt`](LICENSE-CONTENT.txt) |
| Tcl/Tk-Code-Beispiele in den Cheatsheets | **CC0 1.0** (Public Domain) |

Copyright (c) 2025-2026 Gregor Ebbing.

