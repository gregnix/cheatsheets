# Cheatsheet-Generator (`cheatsheet` 0.1)

Das Paket `lib/tm/cheatsheet-0.1.tm` erzeugt zweispaltige PDF-Cheat-Sheets
aus `.csd`-Datendateien. `app/csd_to_pdf.tcl` lädt es und verarbeitet alle
Dateien in `csdata/csd/`.

Das **Datenformat** ist in [csd-format.md](csd-format.md) beschrieben.

---

## Aufruf

```bash
# Alle .csd → out/*.pdf
tclsh app/csd_to_pdf.tcl

# Einzelne Datei
tclsh app/csd_to_pdf.tcl pack.csd

# Alternatives Ausgabeverzeichnis
tclsh app/csd_to_pdf.tcl /tmp/mypdfs
```

---

## Renderer-Verhalten

| Bereich | Verhalten |
|---------|-----------|
| **Tabellen** | Label-Spalte links (bold, grau), Wert-Spalte rechts. Zeilenhöhe durch `_row`. Jede Zeile ist eine Tcl-Liste `{{label} {wert} ?mono?}` mit äußerem `{}`-Wrapper — ohne Wrapper verschieben sich die Felder (→ `expected boolean value`). |
| **Code** | Jede Zeile einzeln in Courier 7pt. Kein Umbruch innerhalb einer Zeile. Keine Backslash-Fortsetzung — jede Zeile muss ein vollständiges Tcl-Statement sein. |
| **Hint** | Gelb-grauer Hintergrund, Helvetica. |
| **List** | Einträge mit `- ` Präfix. |
| **Seitenlayout** | Vor jeder Section: `_sectionHeight` schätzt die Höhe (Zeichenlängen). Überschreitet `y + Höhe` die Spaltenunterkante (`y_max`), folgt Spalten- oder Seitenwechsel. |

---

## Public API

```tcl
package require cheatsheet 0.1

cheatsheet::fromDict  outfile data       ;# dict  -> eine PDF-Seite
cheatsheet::fromDicts outfile datalist   ;# liste -> mehrere Seiten
cheatsheet::render    pdf data           ;# in bestehenden pdf4tcl-Objekt rendern
cheatsheet::getStyle                     ;# aktuelles Layout als Dict
cheatsheet::setStyle  key val ...        ;# Layout-Konstanten überschreiben
```

Layout-Konstanten: siehe [csd-format.md](csd-format.md), Abschnitt *Layout*.

---

## Changelog

### Format-Änderungen in `csdata/csd/`

**Neues CSD-Format (Migration 2026-04):**

- Tabellenzeilen haben jetzt äußere `{}`-Klammern: `{{label}  {value}}` statt `{label  {value}  mono}`.
- Section-level `mono N` ersetzt pro-Zeile mono-Feld für homogene Sections (91 % der Zeilen ohne explizites mono).
- `hint`/`list`-Inhalte: `{text}` statt `"text"` (kein Substitutionsrisiko).
- Leere Code-Zeilen: `""` statt `{}`.

Migration bestehender Dateien: `tclsh app/csd_migrate.tcl`.

**Einzelne Dateien:**

- **`apply-lambda.csd`:** Vollständige `{}`-Zeilen pro Code-Zeile; `make_counter`, Callback-Idiome ergänzt.
- **`tailcall.csd`:** Neue Datei (Tcl 8.6+ `tailcall`).
- **`lmap.csd`:** Beispiel für mehrteilige Labels.
- **`pack.csd`**, **`grid.csd`**, **`place.csd`:** Eigene Sheets zu Tk-Geometrie-Managern.
- **`tcl-compile.csd`:** Tcl/Tk bauen (TEA, Linux, Windows MSYS2).
- **`tclmcairo-cheatsheet.csd`:** Neu — Cairo 2D-Grafik für Tcl.
- **`pdf4tcllib.csd`:** `table::simpleTable`/`table::render` an aktuelle Signaturen angepasst.
- **`pdf4tcl.csd`:** `getStringWidth` als Methodenaufruf korrigiert.
- **`place.csd`:** Tippfehler `relywidth` → `relwidth`/`relheight` behoben.
- **`pdfa.csd`:** PDF/A-Aktivierungscode auf gültige einzeilige Aufrufe korrigiert.

---

## Dateien

| Pfad | Rolle |
|------|-------|
| `app/csd_to_pdf.tcl` | Lädt `cheatsheet`, baut alle `csdata/csd/*.csd` → `out/` |
| `app/csd_to_html.tcl` | Baut alle `csdata/csd/*.csd` → `out/html/` (kein pdf4tcl) |
| `app/csd_editor.tcl` | GUI-Editor für .csd-Dateien |
| `app/csd_migrate.tcl` | Migration alter .csd auf neues Format |
| `csdata/csd/*.csd` | Inhalt der Cheat-Sheets |
| `lib/tm/cheatsheet-0.1.tm` | PDF-Renderer-Paket |
| `docs/csd-format.md` | Format-Referenz |
