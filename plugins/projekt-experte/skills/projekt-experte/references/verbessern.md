# Vorhandenes Project prüfen und verbessern

Reihenfolge ist fest: **ansehen, vorschlagen, auf Ja warten, dann ändern.**

## 1. Ansehen (nur lesen)
Bist du in einem Project, lies zuerst selbst (`analysieren.md`). Sonst siehst du die Einstellungen bei claude.ai nicht von allein. Bitte um das, was du brauchst: die **Project instructions** (Text kopieren), Modellwahl, verbundene Repos, Screenshot von **Usage**, und was nervt. Liegt ein Ordner vor, lies ihn. Sag vorher, welche Schritte du gehen willst.

## 2. Prüfen
- Ziel ein Satz mit prüfbarem Ergebnis?
- Anweisungen kurz (etwa 1.000 bis 3.000 Zeichen, sicher unter 16.000; die App zeigt bis 32.768), mit "Fertig heißt", "Wenn etwas fehlt", "Erst fragen"? Widersprüche?
- Coordinator Opus, Threads Sonnet, Effort passend?
- Nur Repos verbunden, die fast jede Aufgabe braucht?
- `CLAUDE.md` unter 200 Zeilen, keine Geheimnisse in Dateien?
- Übergaben in Dateien statt langer Threads?

## 3. Vorschlag
Höchstens 5 Punkte, wichtigster zuerst, je: was jetzt ist, was ich ändern würde, was es bringt. Ende: "Welche Punkte soll ich umsetzen?" **Dann aufhören und warten.** Ein Ja gilt nur für die genannten Punkte.

## 4. Umsetzen
Vorher Sicherung (auch alten Anweisungstext nach `.projekt-experte/sicherung/` oder im Chat zum Aufheben ausgeben). Nichts entfernen. Danach berichten und mit einer kleinen Aufgabe in einem neuen Thread testen.
