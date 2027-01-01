# Übergabeformular: <Projektname>
Datum: <JJJJ-MM-TT>

## 1. Vorher abhaken
- [ ] claude.ai/code/projects/browse zeigt **New project**
- [ ] (nur bei Code) GitHub verbunden und Claude GitHub App auf dem Repo installiert
- [ ] Benötigte Connectors verbunden: <welche oder "keine">

## 2. Fenster "New project"
| Feld | Eintragen |
|---|---|
| **Name** | <Name> |
| **What do you want to work on?** | <ein Satz mit prüfbarem Ergebnis> |
| **Context** | <Repo / Dateien / "leer lassen"> |
| **Project coordinator** (falls sichtbar) | an |

## 3. Project settings > General > Project instructions (kopieren)
```
# Projekt
Ziel: <ein Satz>. Für: <wer>. Nicht Teil: <was>.
Antworte auf Deutsch, in einfacher Sprache.

# Wo gearbeitet wird
<Repo oder Ordner; was zuerst zu lesen ist>

# Fertig heißt
<konkreter Prüfschritt, z. B. Testbefehl oder "jede Zahl hat eine Quelle">

# Wenn etwas fehlt
Sag in der ersten Nachricht genau, was fehlt, und stoppe. Keine Ersatzdaten.

# Erst fragen
Vor Löschen, Überschreiben, Merge, Force-Push, Veröffentlichen und allem, was Geld kostet.

# Sparsam arbeiten
Erst suchen, dann nur die passende Stelle lesen; unabhängige Abfragen in einem
Schritt. Kleine Fragen selbst beantworten. Höchstens 2 Threads gleichzeitig.
Nur melden, wenn etwas fertig oder blockiert ist. Nie an Prüfungen, Tests,
Sicherungen oder Zustimmungen sparen. Zweimal am selben Fehler gescheitert:
stoppen, Ursache melden und ein stärkeres Modell vorschlagen.

# Wann ein neuer Thread (das Thema entscheidet, keine feste Tokenzahl)
- Thema fertig und Neues folgt: neuer Thread.
- Mitten im Thema und wenig fehlt: hier fertig machen.
- Mitten im Thema, noch viel Arbeit und langer Verlauf oder lange Pause: am
  nächsten fertigen Zwischenstand mit Übergabedatei neu starten, nie mitten in
  Fehlersuche oder Merge.
- Aufträge mit klarem Ende formulieren (Anzahl, Kriterium), nicht offen.

# Übergabe
Bei unfertiger Arbeit _uebergaben/<thema>.md schreiben: Ziel im Wortlaut mit
Verboten, Stand (geprüft/ungeprüft), Entscheidungen, Fehlversuche, was noch
läuft, genau ein nächster Schritt. Dauerhaftes ins Projektgedächtnis.
```

## 4. Project settings > General: Modelle
| Feld | Wahl |
|---|---|
| **Coordinator** (Dirigent) | Opus 5.6 |
| **Threads** (Arbeiter) | Sonnet 5.6, Effort <medium, bei kniffligem Code high> |

## 5. Project settings > Environment
Netzwerk, Secrets, Setup-Skript: <nur was das Vorhaben braucht, sonst "Standard lassen">

## 6. Erste Aufgabe (in das Nachrichtenfeld des Projects)
> <eine kleine, echte, prüfbare Aufgabe>

## 7. Ins Gedächtnis (im Project schreiben: "Merk dir: ...")
- <1 bis 3 feste Entscheidungen>
