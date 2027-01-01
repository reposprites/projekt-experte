# Installieren und erste Schritte

## Installieren (einmal)
**In der App oder im Browser**
1. Öffne [claude.ai/customize/plugins](https://claude.ai/customize/plugins) (in der Desktop-App: **Plugins** oder **Customize > Plugins**).
2. **Add > Add marketplace**, dann `reposprites/projekt-experte` eintragen.
3. **projekt-experte** hinzufügen.
4. Beim Marktplatz **Sync automatically** einschalten. Dann kommen Verbesserungen von selbst.

**Im Terminal**
```
/plugin install projekt-experte --marketplace reposprites/projekt-experte
```
Danach in `/plugin` unter **Marketplaces** das automatische Update einschalten.

Die Menünamen stammen aus der Anthropic-Dokumentation und können bei dir deutsch oder leicht anders sein.

## Der erste Aufruf
Öffne eine **neue** Unterhaltung und schreib:

> Projekt-Experte: Ich will eine Webseite für meinen Verein bauen, die ich selbst pflegen kann.

Er fragt höchstens drei Dinge nach und füllt dann das Übergabeformular aus. Unbekanntes nimmt er an und markiert es mit "(Annahme)".

## Auf dem PC einrichten lassen
1. Lege einen leeren Ordner für dein Vorhaben an.
2. Desktop-App: Tab **Code**, Umgebung **Local**, diesen Ordner wählen.
3. Schreib: `Projekt-Experte: Richte mein Projekt hier ein.`
4. Lies den Plan und sag erst dann Ja.

Wähle nie deinen ganzen Benutzerordner. **Bypass permissions** brauchst du nicht.

## Ein bestehendes Project verbessern
- **Im Project:** Starte einen neuen Thread und schreib `Projekt-Experte: Analysiere mein Projekt.` Er sagt dir, was er lesen konnte und was nicht.
- **Außerhalb:** Kopiere deine Projektanweisung (**Projekteinstellungen > Allgemein**) und schreib `Projekt-Experte: Verbessere meine Projektanweisung:` mit dem Text dahinter.

## Wieder entfernen
Unter [deinen Plugins](https://claude.ai/customize/plugins/yours) **projekt-experte** entfernen. Deine Dateien bleiben. Der Löschschutz ist damit aus.
