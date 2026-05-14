# cheatsheets-Repo Bug-Reports

Entdeckt durch tcltk-manindex Stresstest gegen 428 auto-generierte .csd.

## Bug #1: PDF-Renderer wirft leere Seiten bei zu langen Sections

**Status:** RESOLVED in `lib/tm/cheatsheet-0.1.tm` (CHANGELOG 2026-05-12).
`_renderSection` nimmt jetzt `yVar`/`colVar` per `upvar` und splittet
lange Tabellen/Listen ueber Spalten. `cheatsheet::render` ohne den
24-iter-Spinning-Loop. Verifikation via `app/simulate_columns.tcl`.

**Datei:** `lib/tm/cheatsheet-0.1.tm` -- proc `cheatsheet::render`
**Schwere:** Major -- jede Section mit > ~30 Zeilen Inhalt erzeugt 12 leere Seiten

**Symptom:**
Eine cheatsheet mit einer langen Subcommands-Tabelle (z.B. canvas mit 55
Subcommands, info mit 80, text mit 73) wird gerendert als PDF mit 12+ leeren
Seiten, das eigentliche Content erscheint erst auf Seite 13.

**Ursache:**
In `cheatsheet::render`:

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

Wenn `$need` (geschaetzte Section-Hoehe) groesser ist als
`$C(y_max) - $C(y_start)` (verfuegbare Spalten-Hoehe), passt die Section
in KEINE Spalte. Die for-Schleife versucht 24x neue Spalte/Seite,
jede Iteration ist zwecklos (es passt nirgends), nach 24 Iterationen
gibt sie auf und rendert trotzdem. Resultat: 12-13 leere Seiten.

**Reproducer:**
- Eine .csd erzeugen mit einer `type table` Section, die >30 Rows hat
- `tclsh app/csd_to_pdf.tcl meine.csd` -> PDF mit vielen leeren Seiten

**Loesung A (Renderer-Fix):**
Lange Sections ueber Spalten-/Seitengrenzen hinweg splitten. Konkret:
in `_renderSection` Schleife pro Row pruefen ob noch Platz ist, ansonsten
`_col` aufrufen und Header der Section auf der naechsten Spalte
wiederholen.

**Loesung B (Caller-side):**
Lange Sections schon im .csd-Erzeuger in mehrere kleine Sections splitten,
z.B. `Subcommands (1/3)`, `Subcommands (2/3)`, `Subcommands (3/3)`.

tcltk-manindex 0.3.4 verwendet Loesung B als Workaround (chunkSize=25
Rows pro Subcommand-Section). Loesung A waere die saubere Loesung.

## Bug #2: PDF-Renderer zeigt `?` statt Unicode-Zeichen

**Status:** RESOLVED in `lib/tm/cheatsheet-0.1.tm` (CHANGELOG 2026-05-12).
`_setupFonts` registriert Unicode-TTFs (DejaVu Sans/Mono via
`loadBaseTrueTypeFont` + `createFontSpecCID`). Default `fontMode=strict`:
fehlende TTF erroriert mit klarer Meldung. `warn`/`silent`-Modi fuer
opt-in-Fallback verfuegbar (`cheatsheet::setStyle -fontMode ...`).

**Datei:** `app/csd_to_pdf.tcl` -- pdf4tcl-Setup
**Schwere:** Minor -- visueller Defekt, kein Daten-Verlust

**Symptom:**
Manpages mit Unicode-Zeichen wie `→` (U+2192) oder andere non-ASCII
zeigen im PDF `?`. Im HTML-Renderer (csd_to_html.tcl) korrekt.

**Beispiele:**
- `apply-auto.csd`: enthaelt `→ 1:a 2:bb 3:ccc 4:dddd` -> PDF zeigt `? 1:a...`
- `abstract-auto.csd`: `→ prints` -> PDF zeigt `? prints`

**Ursache:**
pdf4tcl-Standard-Fonts (Helvetica, Courier u.s.w.) sind WinAnsi-Encoded
und enthalten kein U+2192. Der `cheatsheet::_setupFont`-Code (falls
vorhanden) muesste einen Unicode-faehigen Font verwenden oder ein
CIDFont (`pdf4tcl::createBaseFont`/`createBaseTrueTypeFont`).

**Loesungs-Skizze:**
```tcl
# In setup-Phase (vor render):
$pdf createBaseTrueTypeFont MyFont /usr/share/fonts/truetype/dejavu/DejaVuSans.ttf
# oder fuer alle Pages global:
$pdf createBaseFont -encoding utf-8 ...
```

Konkret muss recherchiert werden welche TrueType-Fonts in der pdf4tcl-Version
unterstuetzt werden und wie sie cheatsheet-renderingseitig eingehaengt
werden ohne dass die anderen Cheatsheets brechen.
