# GitHub Wrapped 🎨

**Dein Code. Dein Jahr. Deine Geschichte.**

Verwandle deine GitHub-Historie mit einem Prompt in eine persönliche, illustrierte Welt.

## Jetzt ausprobieren

Kopiere diesen Prompt in einen AI-Agenten, der dieses öffentliche GitHub-Repository lesen kann:

```text
Erstelle mein persönliches GitHub Wrapped für das laufende Jahr mit dem Skill
unter https://github.com/cbries/github-wrapped.

Lies SKILL.md und alle dort benötigten Referenzen vom aktuellen Default-Branch
und verwende für alle Dateien denselben Commit-Stand. Prüfe deine tatsächlich
verfügbaren GitHub-, Datenschutz-, Bildgenerierungs-, Vorschau- und
Exportmöglichkeiten und befolge dann den Skill. Beziehe alle Repositories ein,
die ich analysieren lassen darf, einschließlich privater und Organisations-
Repositories, sofern die Umgebung eine sichere Verarbeitung erlaubt.
Installiere nichts, klone das Repository nicht, gib keine privaten Details
preis und veröffentliche das Ergebnis nicht. Falls der sichere Zugriff auf
Skill oder private Daten nicht möglich ist, erkläre die Einschränkung und
biete ZIP- oder manuelle Nutzung an.
```

Der Agent benötigt einen verfügbaren Weg, GitHub-Dateien zu lesen. Repository-Zugriff und native Bildgenerierung hängen vom Agenten, Konto, den Organisationsrichtlinien und freigeschalteten Werkzeugen ab; dieses Projekt stellt sie nicht bereit.

## Was ist GitHub Wrapped?

GitHub Wrapped verwandelt belegte Beiträge an eigener Software in eine zusammenhängende, humorvolle und detailreiche Illustration. Statt eines Statistik-Dashboards gibt es eine verbundene Miniaturwelt mit Jahreszeiten, kleinen technischen Geschichten, Running Gags und einem versteckten Suchobjekt.

Der Skill bezieht private Daten nur ein, wenn deine Umgebung deren Nutzung erlaubt und sicher verarbeiten kann. An das Bildmodell wird ausschließlich eine anonymisierte Szenenbeschreibung übergeben. Nicht belegte Ereignisse werden nicht erfunden.

## Schnellstart

### Ohne Installation

Nutze den Prompt oben in einem Agenten mit autorisiertem Repository-Lesezugriff. Kein Klon, Konto, Backend, Datenbank, Docker, Python, npm oder eigener Dienst ist erforderlich.

### Installation mit einem Agenten

Kopiere diesen Prompt in deinen Agenten:

```text
Installiere den GitHub-Wrapped-Agent-Skill für deine aktuelle Umgebung aus
https://github.com/cbries/github-wrapped.

Prüfe zuerst Repository und aktuellen Default-Branch. Lies SKILL.md und alle
referenzierten Dateien aus demselben Commit. Ermittle das passende persönliche
Skill-Verzeichnis dieses Agenten und installiere ausschließlich den Skill samt
benötigter Referenzen. Schütze vorhandene Dateien und Anpassungen; überschreibe
keine Konflikte und ändere weder andere Projekte noch globale Konfigurationen.
Prüfe alle installierten Referenzen und nenne den passenden Aufruf. Führe keine
ungeprüften fremden Installationsskripte aus und fordere keine
Administratorrechte an.
```

### Manuelle Installation

Lade die ZIP-Datei des Repositories herunter und kopiere den vollständigen Skill-Inhalt (`SKILL.md`, `references/` und `agents/`) in das passende persönliche Skill-Verzeichnis. Alternativ kannst du die optionalen Installer prüfen und ausführen:

```sh
bash scripts/install.sh --target copilot
bash scripts/install.sh --target claude
bash scripts/install.sh --target codex
bash scripts/install.sh --all
```

PowerShell:

```powershell
.\scripts\install.ps1 -Target copilot
.\scripts\install.ps1 -All
```

Die Installer sind optional, ändern keine Shell-Profile und benötigen keine erhöhten Rechte. Vor der Nutzung bitte [Installations- und Deinstallationsverhalten](scripts/README.md) lesen. `--dry-run` (`-DryRun`) zeigt geplante Änderungen; Updates benötigen `--update` (`-Update`). Für die Deinstallation gibt es `scripts/uninstall.sh` und `scripts/uninstall.ps1`.

## Beispielgalerie

Die Galerie in [`examples/`](examples/) enthält synthetische Stilproben, keine personalisierten GitHub-Wrapped-Ergebnisse, und erklärt, wie echte, freigegebene Arbeiten beigesteuert werden können.

## Ablauf

1. Der Agent prüft tatsächlich verfügbare Werkzeuge, Freigaben, Datenschutzgrenzen und Ausgabemöglichkeiten.
2. Er inventarisiert zugängliche Repositories und prüft die Abdeckung, bevor er belegte persönliche Beiträge auswählt.
3. Sichere, anonymisierte Fakten werden in eine verbundene Bildgeschichte übertragen.
4. Falls ein erlaubtes Bildwerkzeug verfügbar ist, wird eine Illustration erzeugt. Andernfalls gilt der ausdrücklich dokumentierte Fallback.
5. Der Agent nennt Datenlücken ehrlich und speichert keine Daten auf Projektservern.

Der Agent führt keinen Code aus den analysierten Repositories aus, verändert keine GitHub-Daten und veröffentlicht kein Bild.

## Unterstützte AI-Agenten

Der Skill folgt dem offenen [Agent-Skills-Standard](https://agentskills.io/specification). Ein unterstütztes Format garantiert **weder** GitHub-Zugriff noch ein Bildwerkzeug.

| Umgebung | Skill-Format / persönlicher Pfad | GitHub-Analyse | Native Bildgenerierung | Prompt-Fallback |
|---|---|---|---|---|
| GitHub Copilot in VS Code | Unterstützt; `~/.copilot/skills/` | Autorisierte GitHub-Verbindung/Werkzeug erforderlich | Abhängig von aktivierten Agent-Werkzeugen | Ja |
| GitHub Copilot CLI | Unterstützt; `~/.copilot/skills/` | Autorisierter CLI-/MCP-Zugriff erforderlich | Abhängig von aktivierten Werkzeugen | Ja |
| Claude Code | Unterstützt; `~/.claude/skills/` | Konfigurierte autorisierte Werkzeuge erforderlich | Abhängig von aktivierten Werkzeugen | Ja |
| OpenAI Codex CLI / IDE | Unterstützt; `~/.agents/skills/` | Konfigurierte autorisierte Werkzeuge erforderlich | Abhängig von aktivierten Werkzeugen | Ja |
| Cursor | Import und Aufruf von Skills dokumentiert; siehe [Cursor-Dokumentation](https://cursor.com/docs/agent/prompting). Globaler Installationspfad und vollständiges Laden der Referenzen sind hier nicht verifiziert. | Abhängig vom eingerichteten Zugriff | Abhängig von aktivierten Werkzeugen | Ja |
| Andere Agent-Skills-Clients | Nur Formatkompatibilität; nicht einzeln getestet | Clientabhängig | Clientabhängig | Ja |

Unterstützte Skill-Verzeichnisse und Syntax können sich ändern. Bitte die aktuelle offizielle [VS-Code-Referenz](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference), [GitHub-Copilot-CLI-Anleitung](https://docs.github.com/copilot/how-tos/copilot-cli/customize-copilot/add-skills), [Claude-Code-Anleitung](https://code.claude.com/docs/en/skills), [Codex-Anleitung](https://developers.openai.com/codex/skills/) oder Dokumentation deines Agenten prüfen. In VS Code, Copilot CLI, Claude Code und Cursor: `/github-wrapped`; in Codex: `$github-wrapped`. Sonst den Prompt für die Installation ohne Einrichtung verwenden.

## Nutzung und Parameter

```text
/github-wrapped
/github-wrapped 2026
/github-wrapped 2026 Scope=all Style=3d Format=16:9
/github-wrapped 2026 Scope=org Organizations=org-a,org-b Exclude=org-a/demo
/github-wrapped 2026 Scope=workspace Style=comic Seasons=false
/github-wrapped 2026 Thema=space Stil=3d
/github-wrapped 2026 Share=linkedin
/github-wrapped 2026 Output=carousel Slides=5
```

Standardmäßig gilt das aktuelle Kalenderjahr bis heute, alle autorisierten Repositories, eine 3D-Wimmelbildwelt im Format 16:9, hoher Detailgrad, aktivierte Jahreszeiten und Humor, strikter Datenschutz sowie automatische Sprach-, Render- und Ausgabewahl. Alle Parameter sind optional; deutsche und englische Namen werden verstanden.

Alle Optionen und 14 Stile – 3D, Comic, Isometrie, Pixel, Aquarell, Blueprint, Retro, Cyberpunk, Weihnachten, Miniatur, Knetmasse, Skizze, Fantasy und Steampunk – stehen in der [SKILL.md](SKILL.md) und den verlinkten Referenzen. Beim Stilwechsel bleibt die Geschichte erhalten.

Mit `Thema` lässt sich die Bildwelt getrennt vom Stil wählen: `workshop`, `space`, `city`, `garden`, `harbor`, `fantasy-expedition` oder `creative-campus`; `auto` wählt anhand belegter Themen eine passende Kulisse. Das Thema ändert nicht den Zeichenstil oder die Fakten. Eine [Schnellansicht der synthetischen Themenbeispiele](examples/README.md#synthetic-theme-worlds) zeigt die Möglichkeiten.

### Teilen auf LinkedIn

Ein Wimmelbild im Format 16:9 wird im LinkedIn-Feed zur kleinen Karte: Route, Jahresschild und die großen Pointen bleiben erkennbar, kleine Szenen und das Suchobjekt nicht. Für einen wischbaren Beitrag erzählt `Share=linkedin` (oder `Output=carousel` bzw. `Karussell`) das Jahr deshalb als Panorama von links nach rechts: `Slides` (Standard 4, eine je Quartal) einzeln gerenderte 4:5-Folien entlang einer durchgehenden Route, zusammengesetzt zu einem PDF mit 1080 × 1350 px je Seite. Es ist kein hineingezoomtes Bild in Kacheln. `Slides=1` liefert ein einzelnes 4:5-Bild.

Ein LinkedIn-Karussell ist ein als Dokument-Beitrag hochgeladenes PDF; eine Sonderfunktion ist nicht nötig. Das Panorama braucht einen Bildaufruf je Folie und kann daher mehr AI-Credits verbrauchen als ein einzelnes Bild. Der Skill veröffentlicht nie etwas. Details, Grenzen und Quellen: [Social Sharing](references/social-sharing.md).

Dazu liefert der Skill einen kopierfertigen LinkedIn-Post mit Hashtags und einem Hinweis auf KI-generierte Bilder. Er prüft jede Karussell-Naht auf Position und Richtung; unabhängig generierte Folien können diese Prüfung dennoch verfehlen und werden dann als Entwurf statt als nahtlos ausgewiesen.

## Datenschutz

Dieses Projekt hat weder Benutzerkonto, Backend, Telemetrie, Analytics noch einen eigenen Netzwerkdienst. Es speichert keine API-Schlüssel. Repository-Daten unterliegen den Verarbeitungsbedingungen deines AI-Anbieters und der verwendeten Werkzeuge; Cloud-Inferenz kann Prompts an den Anbieter übermitteln. Private und Organisationsdaten dürfen nur verarbeitet werden, wenn deine Umgebung dies erlaubt und einen sicheren Weg bereitstellt. Details stehen in [PRIVACY.md](PRIVACY.md). Es wird keine pauschale Rechts- oder DSGVO-Konformität zugesichert.

## Voraussetzungen und AI-Kosten

- Ein Agent mit Agent-Skills-Unterstützung oder die Möglichkeit, die Markdown-Anweisungen zu lesen und zu befolgen.
- Autorisierter Zugriff auf die zu analysierenden Repositories.
- Für eine fertige Illustration ein aktiviertes Bildgenerierungswerkzeug; andernfalls die explizite Prompt-Only-Option.
- Optionaler Installer: Bash unter Linux/macOS oder PowerShell unter Windows.

Bildgenerierung kann kostenpflichtige AI-Credits verbrauchen oder den Limits deines Anbieters unterliegen. Bitte vor dem Rendern die Preise prüfen.

## Fehlerbehebung

- **Skill wird nicht angezeigt:** Prüfe den Ordnernamen `github-wrapped`, die Dateien `SKILL.md` und `references/` sowie die Unterstützung deines Clients. Lade Skills wie in der Client-Dokumentation beschrieben neu.
- **Private oder Organisations-Repositories fehlen:** Prüfe Konto, Repository-Berechtigungen, Organisations-SSO/App-Freigaben, Pagination und API-Limits. Der Agent muss fehlende Abdeckung nennen; ein rein öffentliches Ergebnis belegt nicht, dass keine privaten Repositories existieren.
- **Kein Bild:** Native Bildgenerierung ist nicht enthalten oder garantiert. Nutze den Prompt-Fallback; eine generische Grafik ist kein Ersatz.
- **Installer lehnt ein vorhandenes Ziel ab:** Er schützt unbekannte oder angepasste Installationen. Prüfe und sichere den Inhalt selbst oder verwende die vorgesehene Update-Option.
- **Nach Deinstallation bleiben Dateien:** Sobald eine verwaltete Datei geändert wurde, bleibt die gesamte Installation absichtlich erhalten; nicht verwaltete Dateien werden ebenfalls bewahrt. Siehe die [Installer-Dokumentation](scripts/README.md).

## Mitwirken

Siehe [CONTRIBUTING.md](CONTRIBUTING.md). Bitte keine privaten Daten, Kundendetails oder nicht freigegebene Bilder einreichen.

## Sponsoring

Wenn dir dein illustrierter Jahresrückblick gefällt, kannst du [das Projekt über GitHub Sponsors unterstützen](https://github.com/sponsors/cbries).

## Lizenz

MIT. Siehe [LICENSE](LICENSE).
