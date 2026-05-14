# CHANGELOG

## 2026-05-13 -- Konvergenz auf docir Tile-Renderer (Adapter-Umbau, vollstaendig)

**Affected:** kein Public-API-Break. cheatsheet::fromDict, fromDicts,
getStyle, setStyle, _sectionHeight haben unveraenderte Signaturen.
`app/csd_to_pdf.tcl` und `app/measure_csd_height.tcl` brauchen
keine Aenderung. `app/csd_to_html.tcl` Aufruf-Signatur erweitert
(neue Optionen `--theme`, `--columns`), Defaults sind kompatibel.

### Changed

- **`lib/tm/cheatsheet-0.1.tm`** -- radikaler Adapter-Umbau,
  **543 LOC -> 84 LOC** (-459). Render-Stack lebt jetzt in
  `docir::tilepdf-0.1.tm`.

- **`app/csd_to_html.tcl`** -- analoger Adapter-Umbau,
  **481 LOC -> 190 LOC** (-291). HTML-Renderer + CSS + Spalten-Split-
  Logik leben jetzt in `docir::tilehtml-0.1.tm`. Neue CLI-Optionen
  als Bonus:
    `--theme NAME` (light/dark/auto/solarized/sepia)
    `--columns N`  (1-4)
    `--outdir DIR`

### Added (in docir, von cheatsheets uebertragen / fuer Konvergenz noetig)

- **`docir::csdSource 0.1`** -- neues Modul. Konvertiert CSD-Dict zu
  Sheets-Liste. Public API: `docir::csd::toSheet`,
  `docir::csd::toSheets`.

- **`docir::tilepdf::renderSheets`** -- alternative Public API neben
  `render`. Nimmt eine fertige Sheets-Liste statt eines DocIR-Streams.

- **`docir::tilehtml::renderSheets`** und **`docir::tilemd::renderSheets`**
  -- analog tilepdf, fuer Symmetrie und damit csdSource ueber alle drei
  Tile-Sinks nutzbar ist.

- **In docir::tilepdf nachgezogen aus cheatsheet-0.1.tm:**
  - Pagination-Fix (`_renderSection` mit `upvar`, per-item Spalten-Split,
    `max_iter`-Spinning-Loop entfernt).
  - Unicode-Font-Pipeline (`_setupFonts`, `_tryLoadFont`, `_fontProblem`,
    `F`-Array, `Style(fontMode)` strict/warn/silent).

### Removed

- **Konstanten `C`, `F`, `COL`, `Style` aus cheatsheet-0.1.tm** --
  jetzt in `docir::tilepdf` zentral. `cheatsheet::setStyle` schreibt
  jetzt in `::docir::tilepdf::Style`.

- **HTML-Renderer-Code aus csd_to_html.tcl** (`section_height`,
  `split_columns`, `html_table`, `html_code`, `html_hint`, `html_list`,
  `render_section_html`, `csd_to_html`, `css`) -- ersetzt durch
  `docir::tilehtml::renderSheets`. `generate_index_html` bleibt
  (cheatsheets-spezifisch).

### Konsumenten

`app/csd_to_pdf.tcl`, `app/measure_csd_height.tcl` und `app/csd_to_html.tcl`
brauchen automatisch installierte/findbare Module: `docir`,
`docir::tilepdf`, `docir::tilehtml`, `docir::csdSource`.

### Vorteile

- Bugfixes (Pagination, Fonts, Themes) in docir wirken jetzt automatisch.
- Neue docir-Features (dark Theme, mehr Spaltenzahlen, code-intro,
  image-Sections, Mixed-Font-Inline) sind sofort fuer CSDs verfuegbar.
- Wartung halbiert sich -- nur noch eine Renderer-Codebasis.
- Tile-Output-Family von docir hat eine konsistente API:
  `renderSheets sheets outFile ?opts...?` ueber PDF/HTML/MD.

## 2026-05-12 -- Patch

Patches by tcltk-manindex 0.3.4 Stresstest gegen 428 auto-generierte Cheatsheets.

## Renderer-Fixes in `lib/tm/cheatsheet-0.1.tm`

### Fix 1: PDF-Pagination -- lange Sections wuerfeln keine leeren Seiten mehr

**Problem (vorher):** Cheatsheet mit einer Section, die hoeher als eine
Spalte ist (z.B. canvas mit 55 Subcommands ~ 964pt vs. ~600pt
Spaltenhoehe), liess `cheatsheet::render` die `_col`-Advance-Schleife
24-mal sinnlos durchlaufen. Resultat: **13 PDF-Seiten, davon 12 leer**.

**Fix:** `_renderSection` nimmt jetzt `yVar`/`colVar` per `upvar` entgegen
und prueft VOR jeder Row, ob noch Platz ist. Wenn nicht, faengt es
selbst neue Spalte/Seite an und wiederholt den Section-Titel als
`"<title> (cont.)"`. `render` ohne 24-iter-Loop.

**Validation:** `app/simulate_columns.tcl` (neu) simuliert die Pagination
ohne pdf4tcl-Render und vergleicht ALT/NEU. Fuer canvas mit einer
Subcommands-Section (55 Rows, 964pt):

  - ALT:  13 Pages, 12 wasted
  - NEU:   2 Pages

### Fix 2: Unicode-Zeichen (z.B. `→`) erscheinen nicht mehr als `?`

**Problem (vorher):** PDF-Standard-Fonts (Helvetica, Courier) sind
WinAnsi-encoded, kennen kein U+2192 (`→`). Cheatsheets aus
Tcl/Tk-Manpages enthalten oft Pfeile in Beispielen:
```
map {x ...} {a bb} → 1:a 2:bb
```
Im PDF stand `?` statt `→`.

**Fix:** `_setupFonts` (neu) wird am Anfang von `render` aufgerufen.
Sucht eine TrueType-Schrift in typischen Linux/macOS/Windows-Pfaden
(DejaVu Sans, Liberation Sans, ...) und registriert sie via
`pdf4tcl::loadBaseTrueTypeFont` als `UniSans`/`UniSansBold`/`UniMono`.
Alle `setFont`-Aufrufe nutzen jetzt indirekt `$F(prop)`/`$F(propBold)`/`$F(mono)`.

Fallback: wenn kein TTF gefunden, bleibt Standard-Fonts (kein Crash,
nur `?` wie vorher). Vollstaendig rueckwaertskompatibel.

**Namespace-Anpassung:** `variable F` in jedem proc, der setFont nutzt
(`_header`, `_section`, `_row`, `_code`, `_hint`, `_renderSection`).

## Neue auto-Cheatsheets in `auto/`

Erzeugt durch `tcltk-manindex/tools/gen-cheatsheets.tcl` aus
TIP-700-Markdown-Manpages (`tcltk-manindex` ist ein separates Tool,
das die Tcl/Tk-Manpages indiziert und in `.csd`-Form bringt).

**428 Tcl/Tk-Manpages indiziert** -- 240 Tcl/Tk-Kommando-Manpages (.n)
plus 196 C-API-Manpages (.3). Davon **21 als manuelle Versionen
erkannt** (existieren bereits in `csdata/csd/`) und uebersprungen.
**Resultat: 407 neue Auto-Cheatsheets in `auto/`.**

Inhalt jedes Auto-Cheatsheets:
- Title + Subtitle (aus NAME-Beschreibung)
- Synopsis (mit TIP-700-spans falls vorhanden, sonst Code-Block-Fallback)
- Subcommands (gechunked zu max 25 Rows je Section)
- Span-Klassen-Statistik
- See also (aus SEE ALSO Section)
- Examples (alle aus EXAMPLES, multi-Line-erhalten)

Banner in jedem Auto-File:
```
# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach csdata/csd/<name>.csd
```

Index: `auto/INDEX.md` listet alle 407 mit Link.

## Neue Tools

### `app/simulate_columns.tcl`

Simuliert `_renderSection` ohne pdf4tcl. Zeigt fuer eine .csd:

- Section-Titel, Type, #Rows, geschaetzte Hoehe
- Page-Count mit ALTER Render-Logik (24-iter-Spinning)
- Page-Count mit NEUER Render-Logik (mit Splitting)

Verwendung:
```
tclsh app/simulate_columns.tcl path/to/file.csd
```

Hilfreich um zu pruefen, welche Cheatsheets mit dem alten Renderer
"wasted pages" produzierten und ob der Fix tatsaechlich wirkt.

## Geaenderte Dateien

```
lib/tm/cheatsheet-0.1.tm  (Fix 1 + Fix 2)
app/simulate_columns.tcl  (neu, Diagnose-Tool)
docs/cheatsheets-repo-bug-reports.md  (neu, Original-Befund)
auto/*.csd                (neu, 407 Files)
auto/INDEX.md             (neu)
```

## Was unveraendert blieb

- Alle 88 handgepflegten Cheatsheets in `csdata/csd/`
- `app/csd_editor.tcl`, `csd_migrate.tcl`, `csd_to_html.tcl`, `csd_to_pdf.tcl`,
  `measure_csd_height.tcl`
- HTML-Renderer (Pagination ist da auch kein Problem -- CSS macht das selbst)

## Live-Test-Status

pdf4tcl ist in der Patch-Umgebung **nicht installiert**, daher kein
Render-Vergleich-PDF mitgepackt. Die Pagination-Logik wurde via
`simulate_columns.tcl` rein-rechnerisch verifiziert. Der Unicode-Fix
ist Code-inspiziert (siehe Procs `_setupFonts`/`_findFont` und
14 `variable F`-Deklarationen). Empfohlen: einmal lokal mit pdf4tcl
einen Stichproben-Test fahren:

```bash
tclsh app/csd_to_pdf.tcl auto/apply-auto.csd
# Erwartet: 1-2 Seiten, "→" im Example korrekt gerendert
tclsh app/csd_to_pdf.tcl auto/canvas-auto.csd
# Erwartet: 2 Seiten statt 13
```

## Patch 2026-05-12 (Hotfix für UniSansBold-Bug)

### Behoben: Renderer crashte mit "font UniSansBold doesn't exist"

**Regression eingefuehrt im ersten Patch:** `_setupFonts` setzte
`F(propBold) = UniSansBold` UNABHÄNGIG davon, ob der entsprechende
`pdf4tcl::loadBaseTrueTypeFont`-Aufruf erfolgreich war. Wenn die
Bold-TTF-Datei nicht gefunden wurde oder pdf4tcl sie ablehnte, schluckte
`catch` den Fehler, aber `F(propBold)` zeigte trotzdem auf einen nicht
registrierten Font. Beim ersten `setFont 14 UniSansBold` kam dann der Crash.

### Neues Design: `fontMode` mit drei Modi

`cheatsheet::setStyle -fontMode strict|warn|silent`

**strict** (neuer Default):
- Errort beim Setup mit konkreter Begruendung wenn ein TTF fehlt oder ladbar.
- Garantiert: entweder vollstaendiger Unicode-Stack oder Crash mit Klartext.
- Empfohlen fuer Builds wo Unicode-Korrektheit zaehlt.

**warn**:
- Schreibt `cheatsheet: WARN -- <konkrete Ursache>` nach stderr.
- Faellt slot-weise auf Standard-PDF-Fonts zurueck (Helvetica/Helvetica-Bold/Courier).
- Resultierende Konfiguration kann gemischt sein -- z.B. Regular+Mono Unicode,
  Bold weiterhin Helvetica-Bold. Funktioniert weil Standard-Fonts immer da sind.

**silent**:
- Wie warn, aber ohne stderr-Output. Fuer Build-Pipelines die `?`-Anzeige in
  Kauf nehmen.

### Garantie

`F($slot)` wird nur gesetzt, wenn der zugehoerige Font-Load tatsaechlich
erfolgreich war. Bei Misserfolg bleibt der initiale Default-Wert
(Helvetica/Helvetica-Bold/Courier) erhalten. Damit zeigt `F` nie auf einen
Font der nicht registriert ist.

## Patch 2026-05-12 (Hotfix 3: CID-Spec war fehlend)

### Behoben: setFont fand UniSansBold trotz erfolgreichem loadBaseTrueTypeFont nicht

**Root Cause:** pdf4tcl trennt zwei Konzepte:
- **Base-Font** (`loadBaseTrueTypeFont`): registriert nur die rohe TTF-Datei
  in `::pdf4tcl::BFP`. Reicht nicht fuer setFont.
- **Font-Spec** (`createFontSpecCID`): erzeugt aus einer Base einen
  Font-Namen, der in `::pdf4tcl::Fonts` landet und damit fuer setFont
  sichtbar wird.

Mein Code rief nur `loadBaseTrueTypeFont` auf. Damit war die TTF zwar
"bekannt", aber `setFont $name` warf "font ... doesn't exist" weil
`$name` nicht in `::pdf4tcl::Fonts` war. Strict-Mode warf keinen
Setup-Error, weil der Base-Load selbst erfolgreich war -- der Fehler
kam erst SPAETER bei setFont, nicht bei Setup.

**Fix:** `_tryLoadFont` macht jetzt beide Schritte:

```tcl
::pdf4tcl::loadBaseTrueTypeFont ${name}Base   $ttfPath
::pdf4tcl::createFontSpecCID    ${name}Base   $name
```

Beide Schritte gehen durch den selben strict/warn/silent-Fehler-Pfad.
Bei Fehler bleibt der initiale Default-Wert (Helvetica/Courier) in F
erhalten.

**Verifiziert:** Mock-Test zeigt nach Setup:
```
::pdf4tcl::Fonts = UniSans UniSansBold UniMono
setFont UniSans     -> OK
setFont UniSansBold -> OK
setFont UniMono     -> OK
```

**Quelle der Erkenntnis:** `csdata/csd/pdf4tcl-cidfont.csd` (deine eigene
hand-gepflegte Doku!) erklaert die zweistufige Pipeline explizit.
Haette ich frueher schon nachschauen koennen.

## Patch 2026-05-13 (Review-Cleanup)

Verbesserungen aus `reviews/2026-05-13-markdown-gesamtbegutachtung.md` und
selbst gefundene Inkonsistenzen.

### Tools

- **`app/csd_to_pdf.tcl`** Header-Cleanup, `argv`-Handling angeglichen an
  `csd_to_html.tcl`: nimmt einzelne Files ODER Verzeichnisse als Argument.
  `--outdir DIR` zum Ueberschreiben des Output-Pfads. `--help`.
- **`app/csd_to_html.tcl`** akzeptiert jetzt auch Verzeichnisse als
  Argument (`tclsh app/csd_to_html.tcl auto/` rendert das ganze
  Auto-Cheatsheet-Verzeichnis).

### Neuer Bug behoben: Auto-Cheatsheets mit Kommentar-Header

`csd_to_html.tcl` und `csd_to_pdf.tcl` lasen .csd-Files via `string trim`
und `dict exists` -- das funktionierte NUR mit reinen Daten-Files ohne
Kommentare. Auto-Cheatsheets von `tcltk-manindex/tools/sync-to-cheatsheets.tcl`
haben aber einen `# AUTO-GENERATED`-Header und schlugen mit
"Invalid CSD: missing title or sections" fehl.

**Fix:** Neuer Loader `lib/csdload.tcl` mit `csdload::load` / `csdload::validate`.
Liest die Datei in einem safe-Interp mit `title`/`subtitle`/`sections` als
Aliase. Damit funktionieren Kommentare, `set`-Statements im Dateikopf, und
alles was beim alten Format auch ging (es ist eine echte Erweiterung).

Beide Renderer nutzen den neuen Loader. Test: 88 manuelle + 407 auto =
**495 Files rendern alle erfolgreich** als HTML (vorher: 407 errors).

### Dokumentation

- **`docs/cheatsheets-repo-bug-reports.md`** Bug #1 (Pagination) und Bug #2
  (Unicode-Font) als RESOLVED markiert mit Verweis auf CHANGELOG 2026-05-12.
- **`README.md`** um `simulate_columns.tcl` und Auto-Cheatsheets-Abschnitt
  ergaenzt.

### Repo-Hygiene

- **`.gitignore`** angelegt: `out/html/` und `out/pdf/` ignoriert,
  `auto/` und `csdata/csd/` bleiben versioniert.
- **`tests/smoke-test.tcl`** angelegt: parst alle .csd-Dateien (88+407=495)
  und rendert eine Stichprobe als HTML. Exit 0/1, geeignet fuer CI.
