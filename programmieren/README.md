# Programmier-Workflow

Ausgewählt sind alle 24 Ideen aus dem Abschnitt **Programmieren** in [`ideen.md`](../ideen.md).
Nicht enthalten sind die Gaming-Ideen und die gemeinsamen Ideen (Modus-Umschalter, Drosseln beim Spielen,
Ressourcen-Warnung), da sie nicht gezielt den Programmier-Workflow betreffen.

> **Stand:** Die Scripts sind noch ungetestet. Sie setzen Hyprland mit Lua-Config voraus.

## Einrichten

```bash
chmod +x programmieren/*.sh
cd programmieren
```

Immer benötigt: `hyprctl`, `jq`, `kitty`, `fzf`, `notify-send`. Weitere Programme stehen in der Tabelle.

Einstellbar per Umgebungsvariable: `PROJECTS_DIR` (Standard `~/Projects`), `CODE_EDITOR` (`code`, sonst `nvim`), `BROWSER` (`firefox`).

Für „Nicht stören“ wird dunst, swaync oder mako verwendet. Bei mako zusätzlich in `~/.config/mako/config`:

```ini
[mode=do-not-disturb]
invisible=1
```

## Features: starten und testen

| Feature | Start | Test / erwartetes Ergebnis | Zusätzlich |
|---|---|---|---|
| Projekt-Öffner | `./projekt-oeffner.sh` | Projekt wählen: Editor auf WS 1, Terminal auf WS 2; mit `.dev-url` im Projekt Browser auf WS 3 | |
| Layout-Sitzungen | `./sitzung.sh speichern`, `./sitzung.sh laden` | Speichern, Fenster schließen, laden: Programme erscheinen auf ihren Workspaces (ohne Inhalte und genaue Anordnung) | |
| Scratchpad-Terminal | `./scratchpad.sh` | Zweimal ausführen: Terminal erscheint und verschwindet | |
| Terminal im selben Ordner | `./terminal-hier.sh` (per Keybind) | In einem Terminal `cd /tmp`, Taste drücken: neues Terminal startet in `/tmp` | |
| Keybind-Übersicht | `./keybinds.sh` | Liste der Shortcuts, durch Tippen filtern | `column` |
| Fenster-Inspektor | `./fenster-inspektor.sh` | Innerhalb von 3 s ein Fenster fokussieren: Window-Rule liegt in der Zwischenablage | `wl-clipboard` |
| Config-Prüfer | `./config-pruefer.sh [watch]` | Fehler in die Config einbauen: Benachrichtigung mit Fehlertext | `inotify-tools` für `watch` |
| Fenster-Suche | `./fenster-suche.sh` | Fenster auf anderem Workspace wählen: Sprung dorthin | |
| Fokus-oder-Starten | `./fokus-oder-starten.sh firefox firefox` | Ohne Firefox: startet. Mit Firefox: springt hin | |
| Präsentationsmodus | `./praesentation.sh` | GTK-Schrift wird größer (`SCALE`, Standard 1.3), keine Popups, kein Idle; erneut ausführen stellt zurück | `gsettings` |
| Lupe | `./lupe.sh in`, `out`, `reset` | Bildschirm zoomt an der Mausposition | |
| Farbwähler | `./farbwaehler.sh hex`, `rgb`, `verlauf` | Farbe anklicken: Wert kopiert und im Verlauf | `hyprpicker`, `wl-clipboard` |
| Text aus Bildbereich | `./ocr.sh` | Bereich mit Text aufziehen: Text kopiert | `grim`, `slurp`, `tesseract` mit `deu`/`eng`, `wl-clipboard` |
| QR-Code-Leser | `./qr.sh` | QR-Code aufziehen: Inhalt kopiert | `grim`, `slurp`, `zbar`, `wl-clipboard` |
| Zwischenablage-Werkzeuge | `./zwischenablage.sh` | `{"a":1}` kopieren, „JSON formatieren“ wählen | `wl-clipboard` |
| Snippet-Menü | `./snippets.sh` | Snippet wählen: kopiert, per Keybind auch getippt. Eigene in `~/.config/hypr-dev/snippets.txt` | `wl-clipboard`, optional `wtype` |
| Port-Übersicht | `./ports.sh` | `python -m http.server` starten, Port 8000 wählen und beenden | `ss` |
| Dev-Server-Status | `./dev-server.sh status`, `open` | Bei laufendem `python -m http.server`: Anzahl im JSON, `open` öffnet den Browser | `ss` |
| Container-Menü | `./container.sh` | Container wählen, dann `logs`, `start`, `stop`, `restart` oder `shell` | `docker` oder `podman` |
| Git-Repo-Übersicht | `./git-uebersicht.sh` | Datei in einem Projekt ändern: Repo wird gelistet | `git` |
| CI- und PR-Anzeige | `./ci-pr.sh status BESITZER/REPO` | JSON mit Review-Anzahl und CI-Status | `gh` (angemeldet) |
| Fertig-Benachrichtigung | `./fertig.sh sleep 5` | Fenster wechseln: Meldung mit „Zum Terminal“ (je nach Daemon per Klick/Aktionsmenü) | `libnotify` |
| Doku-Schnellsuche | `./doku.sh` | `man`, dann `ls`: man-Seite in schwebendem Fenster | |
| Fokus-Timer | `./fokus-timer.sh toggle`, `status` | `WORK_MIN=1 BREAK_MIN=1 ./fokus-timer.sh toggle`, Phasen wechseln nach je 1 Minute | |

## Keybinds (Beispiel)

In die `hyprland.lua` übernehmen, Pfad und Tasten anpassen und auf Konflikte mit vorhandenen Binds prüfen:

```lua
local dir = os.getenv("HOME") .. "/HyprScripts/programmieren/"
local function bind(keys, script, description)
    hl.bind(keys, hl.dsp.exec_cmd(dir .. script), { description = description })
end

bind("SUPER + ALT + P", "projekt-oeffner.sh", "Projekt öffnen")
bind("SUPER + ALT + S", "sitzung.sh speichern", "Sitzung speichern")
bind("SUPER + ALT + L", "sitzung.sh laden", "Sitzung laden")
bind("SUPER + grave", "scratchpad.sh", "Scratchpad")
bind("SUPER + ALT + Return", "terminal-hier.sh", "Terminal im selben Ordner")
bind("SUPER + ALT + K", "keybinds.sh", "Keybind-Übersicht")
bind("SUPER + ALT + I", "fenster-inspektor.sh", "Fenster-Inspektor")
bind("SUPER + ALT + R", "config-pruefer.sh", "Config prüfen")
bind("SUPER + ALT + W", "fenster-suche.sh", "Fenster suchen")
bind("SUPER + ALT + B", "fokus-oder-starten.sh firefox firefox", "Browser")
bind("SUPER + ALT + M", "praesentation.sh", "Präsentationsmodus")
bind("SUPER + ALT + plus", "lupe.sh in", "Zoom +")
bind("SUPER + ALT + minus", "lupe.sh out", "Zoom -")
bind("SUPER + ALT + C", "farbwaehler.sh hex", "Farbwähler")
bind("SUPER + ALT + O", "ocr.sh", "Text erkennen")
bind("SUPER + ALT + Q", "qr.sh", "QR-Code lesen")
bind("SUPER + ALT + V", "zwischenablage.sh", "Zwischenablage-Werkzeuge")
bind("SUPER + ALT + N", "snippets.sh", "Snippets")
bind("SUPER + ALT + SHIFT + P", "ports.sh", "Ports")
bind("SUPER + ALT + D", "container.sh", "Container")
bind("SUPER + ALT + G", "git-uebersicht.sh", "Git-Übersicht")
bind("SUPER + ALT + H", "doku.sh", "Doku-Suche")

-- Menüfenster schweben lassen
hl.window_rule({ match = { class = "^(hypr-dev)$" }, float = true })
```

## Waybar-Module (Beispiel)

In die Waybar-Config eintragen, die Module z. B. in `modules-right` aufnehmen und die Pfade anpassen:

```jsonc
"custom/devserver": {
  "exec": "~/HyprScripts/programmieren/dev-server.sh status",
  "on-click": "~/HyprScripts/programmieren/dev-server.sh open",
  "return-type": "json", "interval": 5
},
"custom/ci": {
  "exec": "~/HyprScripts/programmieren/ci-pr.sh status BESITZER/REPO",
  "on-click": "~/HyprScripts/programmieren/ci-pr.sh open BESITZER/REPO",
  "return-type": "json", "interval": 120
},
"custom/fokus": {
  "exec": "~/HyprScripts/programmieren/fokus-timer.sh status",
  "on-click": "~/HyprScripts/programmieren/fokus-timer.sh toggle",
  "return-type": "json", "interval": 1
}
```
