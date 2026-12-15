<p>
  <img src=".github/social-preview.jpg" width="100%" alt="GitHub Wrapped, ein Agent Skill, der dein GitHub-Jahr als Wimmelbild erzählt: Eine kleine Figur und ein Roboter fahren auf einer leuchtenden orangen Schiene über schwebende Inseln mit Werkstatt, Gewächshaus und Sternwarte im Abendlicht">
</p>

# GitHub Wrapped 🎨

**Dein GitHub-Jahr als Wimmelbild.** GitHub Wrapped ist ein Skill für deinen KI-Coding-Agenten. Statt Commits zu zählen, erzählt er in kleinen Szenen, woran du tatsächlich gearbeitet hast. Du hast an der CI-Pipeline geschraubt? Dann fährt in deiner Werkstatt vielleicht ein Päckchen durch die Prüfstation und bekommt die Freigabe zur Auslieferung.

[Jetzt ausprobieren](#jetzt-ausprobieren) · [14 Stile und 7 Bildwelten entdecken](examples/README.md) · [English](README.md)

<p>
  <a href="#weltraum-in-3d"><img src="examples/themes/space.jpg" width="32%" alt="Eine kleine Raumfahrerin und ein Roboter zwischen Asteroidenwerkstatt, Sternwarte und Ringplanet"></a>
  <a href="#werkstatt-in-pixelart"><img src="examples/styles/pixel.jpg" width="32%" alt="Pixelart: Auf einer verschneiten Steinbrücke reicht ein Roboter einer Figur einen Schraubenschlüssel"></a>
  <a href="#werkstatt-in-aquarell"><img src="examples/styles/watercolor.jpg" width="32%" alt="Aquarell: Dieselbe Szene mit Figur, Roboter und verschneiter Brücke in weichen Wasserfarben"></a>
</p>

*Klick auf ein Bild, um zum passenden Aufruf zu springen. Banner und Vorschauen sind KI-generierte Illustrationen fiktiver Szenen, keine persönliche GitHub-Historie.*

## Jetzt ausprobieren

**Skill schon installiert?** Gib im Chat deines Agenten diesen Aufruf ein, nicht im Terminal (in Codex: `$github-wrapped`):

```text
/github-wrapped
```

Ohne weitere Angaben entsteht ein 3D-Wimmelbild im Format 16:9 für das laufende Jahr bis heute. Der Agent berücksichtigt alle Repositories, die du analysieren lassen darfst, und nennt Lücken in der Abdeckung. Bei verfügbarem Dateiexport findest du das Ergebnis unter `~/GitHub-Wrapped/<Jahr>/`.

**Ohne Installation:** Kopiere diesen Prompt in einen Agenten, der das öffentliche Repo lesen kann:

```text
Erstelle mein GitHub Wrapped für das laufende Jahr mit https://github.com/cbries/github-wrapped.
Lies SKILL.md und die benötigten Referenzen aus demselben Commit des Default-Branches.
Nutze nur freigegebene Daten, die du sicher verarbeiten kannst. Nichts installieren, klonen oder veröffentlichen.
Nenne Zugriffslücken. Hast du kein Bildwerkzeug, gib mir den fertigen Bildprompt.
```

Der Skill liefert die Anleitung, nicht den GitHub-Zugang oder das Bildmodell. Beim Rendern können KI-Credits deines Anbieters anfallen. Zum Ausprobieren ohne Bildaufruf und ohne GitHub-Abfrage nutze im lokalen Repository `/github-wrapped Scope=workspace Render=prompt`.

## Drei Beispiele zum Nachmachen

`Thema` bestimmt, **wo die Geschichte spielt**. `Stil` bestimmt, **wie sie gezeichnet wird**. In der zweiten und dritten Vorschau reicht der Roboter denselben Schraubenschlüssel – einmal in Pixeln, einmal in Aquarell. Die Aufrufe übertragen den jeweiligen Look auf *dein* Jahr, statt das Beispielbild zu kopieren.

### Weltraum in 3D

```text
/github-wrapped 2026 Thema=space Stil=3d Format=1:1
```

### Werkstatt in Pixelart

```text
/github-wrapped 2026 Thema=workshop Stil=pixel Format=1:1
```

### Werkstatt in Aquarell

```text
/github-wrapped 2026 Thema=workshop Stil=watercolor Format=1:1
```

Hier kannst du [alle Zeichenstile ansehen](examples/README.md#synthetic-style-specimens) oder [die sieben Bildwelten nebeneinander vergleichen](examples/README.md#synthetic-theme-worlds). Ohne Jahreszahl gilt das laufende Jahr. Mit `Thema=auto` wählt der Agent eine Kulisse, die zu deiner Arbeit passt.

## Teilen auf LinkedIn

```text
/github-wrapped 2026 Thema=space Share=linkedin Slides=4
```

Du bekommst vier illustrierte Seiten im Format 4:5 als wischbares PDF. Dazu gibt’s einen Beitragstext zum Kopieren: mit einem persönlichen Rückblick, belegten und teilbaren Highlights, einer Erklärung zu jedem Bild, Absätzen, Hashtags und einem Hinweis auf die KI-generierten Bilder. Der Beitrag ist standardmäßig auf Deutsch; mit `Sprache=Englisch` erhältst du ihn auf Englisch. Das sind **vier Bildaufrufe**, einer pro Seite. Jede Seite zeigt eine eigenständige Szene; der Agent prüft die Ränder auf unerwünschte angeschnittene Verbindungen und meldet ungelöste Probleme. Du prüfst den Beitrag und lädst ihn selbst hoch; nichts wird automatisch veröffentlicht. Für ein einzelnes Hochformatbild samt Text genügt `Slides=1`.

[Karussellformat, Kosten und Export](references/social-sharing.md) · [Alle Optionen einschließlich Repository-Filtern](SKILL.md)

## Dauerhaft installieren

Wenn du den Skill öfter nutzen möchtest, lade das Repository als ZIP herunter und entpacke es. Lies die [Installer-Anleitung](scripts/README.md) und führe im entpackten Hauptverzeichnis den Befehl für deine Plattform aus. Für Copilot:

```sh
bash scripts/install.sh --target copilot
```

```powershell
.\scripts\install.ps1 -Target copilot
```

Für Claude Code oder Codex ersetze `copilot` durch `claude` oder `codex`. `--dry-run` (PowerShell: `-DryRun`) zeigt die geplanten Änderungen. Administratorrechte oder Änderungen am Shell-Profil sind nicht nötig.

<details>
<summary>Weitere Installationswege und unterstützte Agenten</summary>

- **Manuell installieren:** Kopiere `SKILL.md`, `references/` und `agents/` in einen persönlichen Skill-Ordner namens `github-wrapped`. Für [Copilot in VS Code](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference) und die [Copilot CLI](https://docs.github.com/copilot/how-tos/copilot-cli/customize-copilot/add-skills) liegt er unter `~/.copilot/skills/`, für [Claude Code](https://code.claude.com/docs/en/skills) unter `~/.claude/skills/`, für [Codex](https://developers.openai.com/codex/skills/) unter `~/.agents/skills/`.
- **Vom Agenten installieren lassen:** Bitte ihn, Skill und Referenzen aus demselben Commit zu lesen, sein persönliches Skill-Verzeichnis zu ermitteln, Anpassungen zu bewahren und die installierten Referenzen zu prüfen. Keine ungeprüften Installer ausführen.
- **Weitere Clients:** Das Repo folgt dem [Agent-Skills-Standard](https://agentskills.io/specification). Hinweise zum Import und Aufruf findest du etwa in der [Cursor-Dokumentation](https://cursor.com/docs/agent/prompting) oder beim jeweiligen Client. Dateizugriff und Bildgenerierung hängen von den aktivierten Werkzeugen ab, nicht vom Skill-Format.
- **Aktualisieren oder entfernen:** Die [Installer-Anleitung](scripts/README.md) erklärt Installationsziele, Sicherungskopien, Updates und den Schutz geänderter Dateien bei der Deinstallation.

</details>

## Was passiert mit meinen Daten?

Der Agent wählt belegte Fakten aus freigegebenen Repositories und macht daraus eine anonymisierte Szenenbeschreibung. Private Diffs, Namen und interne URLs gehören nicht in den Bildprompt. Private oder Organisationsdaten bleiben außen vor, wenn kein sicherer Verarbeitungsweg besteht. Beim Karussell kann die zuvor generierte Folie zusätzlich als Bildreferenz dienen.

Das Projekt betreibt weder ein Backend noch Telemetrie und speichert keine API-Schlüssel. Für deinen Agenten und seine Werkzeuge gelten weiterhin die Bedingungen deines Anbieters. Details: [Datenschutz](PRIVACY.md).

<details>
<summary>Fehlerbehebung: Skill, Repositories oder Bild fehlen</summary>

- **Aufruf nicht verfügbar?** Prüfe, ob der Ordner `github-wrapped` im persönlichen Skill-Verzeichnis liegt und `SKILL.md` sowie `references/` enthält. Lade die Skills nach Anleitung deines Clients neu.
- **Nur öffentliche Repositories?** Prüfe Konto, Berechtigungen, Organisationsfreigaben, Pagination und API-Limits. Ein rein öffentliches Ergebnis bedeutet nicht, dass es keine privaten Beiträge gibt.
- **Kein Bildwerkzeug?** Bei `Render=auto` liefert der Agent stattdessen einen eigenständig nutzbaren Bildprompt. Mit `Render=prompt` forderst du ihn ausdrücklich an.

</details>

[Ein Beispiel beisteuern](examples/README.md#contributing-genuine-results) · [Beitragsrichtlinien](CONTRIBUTING.md) · [GitHub Wrapped unterstützen](https://github.com/sponsors/cbries) · [MIT-Lizenz](LICENSE)
