![Projekt-Experte](medien/titelbild.png)

# Projekt-Experte

Du hast ein Claude Code Project angefangen und weißt nicht, wo du klicken oder was du eintragen sollst? Der **Projekt-Experte** ist ein Plugin, das dich auf Deutsch durchführt. Du beschreibst dein Vorhaben in einfachen Worten.

![Ablauf](medien/ablauf.png)

## Was er kann
| Du sagst | Du bekommst |
|---|---|
| "Ich will eine Webseite für meinen Verein bauen." | Ein ausgefülltes Übergabeformular: Name, Ziel, Anweisungen, Modelle, erste Aufgabe |
| "Richte es auf meinem PC ein." | Einen Plan und nach deinem Ja die Ordner und Dateien |
| "Verbessere meine Projektanweisung:" + Text | Schwächen, neue Fassung zum Kopieren und was sich geändert hat |
| "Analysiere mein Projekt." (im Project) | Er liest, was er dort lesen kann, und schlägt höchstens 5 Verbesserungen vor |
| "Warum verbrauche ich so viele Tokens?" | Spartipps, ehrlich als gemessen oder geschätzt markiert |
| "Wo klicke ich?" | Den nächsten Klick, mit deutschen und englischen Menünamen |

## Voraussetzungen
- Ein Claude-Abo, in dem **Projects** freigeschaltet ist (Pro, Max, Ultra, Team oder Enterprise). Projects ist eine Beta.
- Für Code: ein GitHub-Konto.
- Für die Einrichtung auf dem PC: die Claude-Desktop-App oder Claude Code.

## Los geht's
**[Installieren und erste Schritte](anleitung/START.md)** · [Die Einstellungen in Bildern](anleitung/ANLEITUNG.md) · [Häufige Fragen](anleitung/FAQ.md) · [Änderungen](CHANGELOG.md)

## Sicherheit
- Er ist angewiesen, **nichts zu löschen**, vor Änderungen eine Kopie anzulegen und bei Bestehendem auf dein Ja zu warten.
- In Ordnern, die er einrichtet, blockt ein kleines Skript in Claude Code zusätzlich die üblichen Löschbefehle. Das ist ein Netz, **keine Garantie**. Halte ein Backup deiner wichtigen Dateien.
- Das Skript sendet nichts ins Netz. Du kannst es [selbst lesen](plugins/projekt-experte/hooks/loeschschutz.sh).
- Trage nie Passwörter oder Schlüssel in den Chat ein.

## Lizenz
[PolyForm Internal Use 1.0.0](https://polyformproject.org/licenses/internal-use/1.0.0), private Nutzung ist ebenfalls erlaubt. Nutzen und anpassen ja, weitergeben oder verkaufen nein. Details: [Lizenztext](LICENSE) und [Lizenz-Hinweis](LIZENZ-HINWEIS.md).

*Nicht von Anthropic und nicht von Anthropic geprüft. Claude ist eine Marke von Anthropic.*
