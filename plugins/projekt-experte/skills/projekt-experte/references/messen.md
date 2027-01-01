# Messen und optimieren (für Fortgeschrittene)

Alle Zahlen stammen aus **einem einzigen Projekt** mit wenigen Läufen (Dezember 2026). Erfahrungswissen, kein Gesetz. So weitergeben.

## Wohin die Tokens gehen
- Ein Projekt-Thread startete mit rund 96.000 Tokens, normale Chats mit 74.000 bis 80.000 (**gemessen**).
- Größte Posten (Anteile **geschätzt**): Werkzeuge ~33.000, Grundregeln ~21.000, Skill-Liste ~14.000, Regeln für Threads ~9.000, Connectors ~9.000, Helfer-Liste ~6.000, Anweisungen ~3.000.
- 12 Threads, 568 Schritte, 111 Millionen Tokens, **97 % davon erneutes Lesen** (**gemessen**). Eine normale Aufgabe: 20 bis 35 Schritte.

## Weiterführen oder neu?
Die Regel steht in `tokens-und-modelle.md`: Das Thema entscheidet.
- Ein Neustart kostet etwa so viel wie 40 Schritte mit 100.000 Tokens Ballast (**gerechnet**).
- Ein Wechsel allein nach Größe hätte in 4 langen Threads rund 16 % Tokens gespart, nach API-Preisen aber 2 bis 9 % mehr gekostet (**gerechnet, nicht gemessen**).

## Preise (relativ zur normalen Eingabe, Stand 31.12.2026)
Cache schreiben 1,25-fach (5 Min) oder 2-fach (1 Std). Cache lesen 0,025- bis 0,1-fach, bei Opus 5.6 und Sonnet 5.6 0,05-fach. Vor Entscheidungen prüfen: https://platform.claude.com/docs/en/about-claude/pricing und https://code.claude.com/docs/en/prompt-caching

## Wiederkehrende Abläufe: hier lag der messbare Gewinn
30 bis 53 % Kosten weniger (**gemessen**, je ein Lauf, Kurzvideos mit Helfern).
1. Zuerst messen: Dort lagen rund 90 % der Kosten in einem Schritt.
2. Was half: niedriger Effort **mit fester Mindest-Qualität**, Obergrenze für den Prüf-Helfer, nur nötige Abschnitte lesen, feste Korrekturen als normales Programm.
3. Was schadete: niedriger Effort ohne Mindest-Qualität (teurer als vorher), Prüfer mit niedrigem Effort (Fehler rutschte durch).

## Selbst nachmessen
- Protokolle unter `~/.claude/projects` (JSONL) per Skript zählen, Subagenten mitnehmen, jede Antwort-ID einmal.
- Neue Eingabe, Cache schreiben, Cache lesen und Ausgabe getrennt, mit aktuellen Preisen gewichten.
- Gleiche Aufgabe 2 bis 3 Mal mit und ohne Regel, frische Chats, gleicher Rechner und Stand. Weniger Tokens zählt nur bei gleich gutem Ergebnis.

## Gute Übergabe
1. Ziel im Wortlaut, mit Grenzen und Verboten
2. Stand: geprüft, ungeprüft, wo es liegt (Commit)
3. Entscheidungen mit Grund
4. Fehlversuche und warum
5. Was noch läuft und nicht doppelt gestartet werden darf
6. Genau ein nächster Schritt

Keine Schlüssel oder Passwörter. Den alten Chat nicht löschen.
