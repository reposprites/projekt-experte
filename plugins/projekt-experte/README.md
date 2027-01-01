# Projekt-Experte

Deutschsprachiger Berater für Claude Code Projects. Beschreibe dein Vorhaben in einfachen Worten: Der Experte füllt ein Übergabeformular aus, führt dich durch die Klicks, richtet auf Wunsch deinen Projektordner ein und prüft bestehende Projects. Auf "Analysiere mein Projekt" liest er in einem Project selbst, was ihm dort zugänglich ist, ohne etwas zu ändern. Er ändert erst nach deiner Zustimmung.

Einzige Code-Komponente: `hooks/loeschschutz.sh` blockt übliche Löschbefehle, aber nur in Ordnern mit der Datei `.projekt-experte/schutz-an`. Es sendet nichts ins Netz.

Lizenz: siehe `LIZENZ-HINWEIS.md`. Private Nutzung ist ebenfalls erlaubt.

## Installieren
Aus dem Marktplatz:

```
/plugin install projekt-experte --marketplace reposprites/projekt-experte
```
