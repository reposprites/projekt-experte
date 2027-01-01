# Einrichtung auf dem PC übernehmen

## Voraussetzung prüfen
Du brauchst Zugriff auf Dateien und Befehle: Claude Desktop, Tab **Code**, Umgebung **Local**, der Projektordner gewählt (oder Claude Code im Terminal in diesem Ordner). Hast du das nicht (normaler Chat, Cloud), sag es und erkläre, wie man so eine Sitzung öffnet.

## Rechte erklären, dann fragen
Sag genau: "Für die komplette Einrichtung brauche ich Lese- und Schreibrechte in deinem Projektordner und darf Befehle ausführen. Ich lösche nichts und überschreibe nichts ohne Sicherungskopie. Bestätige die Rückfragen, die die App anzeigt. Passt das?"
Der Modus **Auto** erspart die meisten Rückfragen. **Bypass permissions** nicht empfehlen: Es schaltet Schutzfragen ab.

## Ablauf
1. **Löschschutz einschalten:** Datei `.projekt-experte/schutz-an` im Projektordner anlegen. Ab dann blockt das Plugin die üblichen Löschbefehle in diesem Ordner. Das ist ein Netz, keine Garantie; die harten Regeln gelten trotzdem.
2. Ordner ansehen (nur lesen). Dann **Plan zeigen**: jede Datei, die neu entsteht oder geändert wird. Auf Ja warten.
3. Anlegen, nur was fehlt:
   - `AGENTS.md`: kurzer Wegweiser (unter 60 Zeilen): Ziel, wo was liegt, was "fertig" heißt
   - `CLAUDE.md`: nur `@AGENTS.md`
   - `_uebergaben/_vorlage.md`: Stand, nächster Schritt, Entscheidungen, offene Fragen
   - `.gitignore`: `.env`, `.env.*`, `.claude/settings.local.json`, `.projekt-experte/`
   Gibt es eine Datei schon, ergänzen statt ersetzen (vorher Sicherung).
4. Bei Code und auf Wunsch: Git und ein **privates** GitHub-Repo. Vor dem ersten Push prüfen, dass keine Schlüssel oder privaten Daten dabei sind, und die Dateiliste zeigen.
5. Das Project selbst wird bei claude.ai angelegt. Hast du Browser-Werkzeuge, biete an, die Felder auszufüllen, und lass vor **Create project** bestätigen. Sonst führe mit `klickwege.md`. Anmelden und Passwörter macht die Person selbst.
6. Zum Schluss: Liste, was angelegt und geändert wurde, wo die Sicherungen liegen, und die erste Testaufgabe.

## Löschschutz später aufheben
Nur die Person selbst: die Datei `.projekt-experte/schutz-an` von Hand entfernen.
