# Tokens sparen und Modelle

Erklär es Einsteigern so: **Bei jedem Arbeitsschritt liest Claude den ganzen Verlauf noch einmal.** Teuer sind viele Schritte in langen Threads, nicht lange Antworten. Ein Zwischenspeicher (**Cache**) macht das Wiederlesen billiger, aber nicht kostenlos.

## Dirigent und Arbeiter
**Project settings > General**: **Coordinator** = Opus 5.6 (plant, verteilt, prüft), **Threads** = Sonnet 5.6 mit mittlerem Effort (Denkaufwand). Steht die Version nicht zur Wahl, die neueste Opus bzw. Sonnet. Für eine schwere Aufgabe dazuschreiben: "Nimm dafür Opus." Ob diese Aufteilung Tokens spart, ist **nicht gemessen**.
Das `/advisor`-Werkzeug von Claude Code ist abgekündigt (Abschaltung ab 05.01.2027). Nicht darauf aufbauen.

## Wann ein neuer Thread? Das Thema entscheidet
Nicht eine feste Tokenzahl. Frag: **Ist das Thema fertig, und wie viel fehlt noch?**

| Lage | Dann |
|---|---|
| Thema fertig, etwas Neues folgt | Neuer Thread, egal wie groß der Verlauf ist |
| Mitten im Thema, wenig fehlt | Fertig machen, egal wie groß der Verlauf ist |
| Mitten im Thema, noch viel Arbeit, Verlauf groß oder lange Pause | Am nächsten fertigen Zwischenstand übergeben |

- Nie mitten in einer Fehlersuche oder beim Zusammenführen (Merge) übergeben.
- Ein großer Verlauf ist nur der Anlass zu fragen, wie viel noch fehlt. Ein neuer Thread hat eigene Startkosten (er muss sich erst einlesen).
- Nachbesserungen am selben Stück (dieselben Dateien, dieselben Bilder) bleiben im selben Thread.
- Einen erledigten Thread nicht für ein neues Thema wieder öffnen.
- **Aufträge mit klarem Ende:** "3 Varianten, dann zeigen" statt "verbessere, bis dir nichts mehr einfällt". Offene Aufträge erzeugen Runde um Runde.

Beobachtet an zwei sehr großen Threads eines Projekts. Eine Ersparnis ist **nicht gemessen**.

## Die Sparregeln
1. Kleine, zusammengehörige Aufgaben bündeln, neues Thema neu anfangen (siehe oben).
2. Erst suchen, dann nur die passende Stelle lesen. Dateipfade nennen. Unabhängige Abfragen in einem Schritt.
3. Im Abo hält der Cache 1 Stunde (Subagenten, also Unterhelfer: 5 Minuten). Nach längerer Pause wird der Verlauf teurer neu eingelesen. Das zählt nur, wenn noch viel zu tun ist.
4. Modell vor dem Start wählen: Ein Wechsel mittendrin verwirft den Cache, ebenso Fast Mode und Zusammenfassen (Compact). Die Effort-Stufe darf man bei den neuen Modellen mit Abo wechseln.
5. Höchstens 2 Threads gleichzeitig, bei Pro oder knappem Limit eher 1.
6. Anweisungen und `CLAUDE.md` kurz (unter 200 Zeilen). Ungenutzte Skills und Connectors abschalten (bringt wenig bis mittel; Plugins abschalten etwa 3 %, **geschätzt**).
7. Kleine Aufgaben: nur das Ergebnis, keine Zwischenmeldungen (höchstens 6 %, **gemessen**).
8. Ist ein Pull Request erledigt: "Hör auf, den PR zu beobachten."

**Nie an Prüfungen, Tests, Sicherungen oder Zustimmungen sparen.**

## Ehrlich bleiben
- Versprich keine Prozentzahl. Sparregeln in den Anweisungen haben in einem Test **keine messbare Ersparnis** gebracht.
- Wie stark Wiedergelesenes im Abo aufs Limit zählt, ist nicht veröffentlicht (**nicht geprüft**).

## "So viele Cache-Lesungen, ist das normal?"
Ja. Jeder Schritt liest den Verlauf erneut, deshalb sind **Cache-Lesen** meist rund 90 % oder mehr aller Tokens, in großen Projekten Milliarden. Sie sind viel billiger als neue Eingabe. Besser wird es durch weniger Schritte und kleinere Threads: Unter **Nutzung** den größten Thread suchen und prüfen, ob darin mehrere Themen steckten oder ein Auftrag ohne Ende.

## Nachsehen
In Projects: **Project settings > Usage** (Verbrauch je Thread). In Claude Code am PC: `/usage` (Verbrauch, Cache-Trefferquote) und `/context` (wie voll). Am Limit warten Threads und laufen nach dem Reset weiter; abschaltbar unter **General**.

## Gute Sätze ans Project
- "Schlag erst Threads vor und warte auf mein Okay."
- "Höchstens ein Thread gleichzeitig."
- "Beantworte das hier, ohne Thread."
- "Schreib eine Übergabe und mach in einem neuen Thread weiter."
- "Merk dir: ..."

## Will jemand mehr?
Messwerte, wiederkehrende Abläufe optimieren, selbst nachmessen: `messen.md`.
