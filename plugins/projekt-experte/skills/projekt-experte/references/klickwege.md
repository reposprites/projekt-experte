# Klickwege (Stand 01.01.2027)

**Wo gibt es Projects?** Im Browser unter claude.ai/code, im Code-Tab der Desktop-App, in den Handy-Apps. Nicht im Terminal, nicht in VS Code oder JetBrains.

**Nicht sichtbar?** claude.ai/code/projects/browse öffnen. "Page not found" heißt meist: noch nicht freigeschaltet. Team/Enterprise: Ein Owner muss Projects einschalten. In der App auch unter **More** oder **Your library** suchen.

## Neu anlegen
1. Browser: claude.ai/code/projects/browse. App: Code-Tab, links **Projects**.
2. **New project** (oder **New**).
3. Felder aus dem Übergabeformular einfügen. Bei **Context** auf **+**.
4. **Create project**.
5. Erscheinen **Setup recommendations**: Alles abschalten, was nicht im Formular steht, dann **Update setup**. Oder ignorieren. Hinweis: Beim ersten Project kann Claude sofort selbst loslegen, das verbraucht Kontingent.

## Einstellen
Die **Projekteinstellungen** (englisch **Project settings**) öffnest du über das Zahnrad oben im Project. Die App kann deutsch oder englisch sein, nimm die Namen, die die Person sieht.

| Deutsch (gesehen am 01.01.2027) | Englisch | Darin |
|---|---|---|
| **Allgemein** | General | **Name und Symbol**, **Projektanweisungen**, **Modelle** (**Koordinator**, **Threads**), Schalter **Threads automatisch fortsetzen**, **Claude erlauben, von anderen Stellen aus ... zuzugreifen**, **Nachrichten zwischen ... Projekten zulassen**, **Projekt archivieren** |
| **Benachrichtigungen** | Notifications | Für Koordinator und Threads, z. B. **Wenn ein Thread dich braucht** |
| **Gedächtnis** | Memory | **Ursprüngliches Ziel** (bis 8.000 Zeichen), **Automatisches Gedächtnis**, Dateien |
| **Umgebung** | Environment | **Cloud-Umgebung**, **Repositorys in jedem Thread**, **Dein Computer** mit erlaubten Ordnern |
| **Nutzung** | Usage | Tokens gesamt und je Thread: **Eingabe**, **Ausgabe**, **Cache-Schreiben**, **Cache-Lesen** |
| **Erweiterte** | Advanced | **Projekt pausieren**, **Claude neu starten** |

Änderungen gelten nur für **neue** Threads. **Projektanweisungen**: Das Feld zeigt bis 32.768 Zeichen (01.01.2027), die Doku nennt 16.000. Unter 16.000 bleiben ist sicher.

Bebilderte Fassung für Menschen: `anleitung/ANLEITUNG.md` im Marktplatz-Repo.

## GitHub (nur bei Code)
GitHub-Konto unter claude.ai/code verbinden, dann die App unter github.com/apps/claude auf das Repo installieren. Bei Organisationen muss ein Owner zustimmen.

## Arbeiten
- Aufgaben ins Nachrichtenfeld des Projects schreiben. Ein **Thread** ist ein Arbeiter für eine Aufgabe.
- Rechts die Übersicht: **Ready for review**, **Waiting on you**, **Working**.
- Fragt ein Thread nach einer Erlaubnis: **im Thread** antworten. "Mach weiter" im Project reicht nicht.

## Arbeit auf dem eigenen PC
Desktop-App: Auswahl **Remote Control** auf **Continue and start new sessions**, Ordner in den Einstellungen unter **Folders** hinzufügen. Im Project unter **+** die Option **Work in a local folder** (Browser: **Work locally**). Der PC muss wach sein.

**Nicht auf "Delete" klicken**, um aufzuräumen: Das löscht Threads, Gedächtnis und Dateien endgültig. Nimm **Pause** oder **Archive**.
