# Script-Ideen für Hyprland

Ideensammlung mit den Schwerpunkten **Gaming** und **Programmieren**. Aus dieser Liste können später einzelne Scripts ausgewählt und umgesetzt werden.

**Aufwand (grob geschätzt):**

- **klein**: wenige Zeilen, meist ein paar `hyprctl`-Aufrufe
- **mittel**: etwas Logik, Zustand, Menü oder externe Tools
- **groß**: Hintergrunddienst, mehrere Teile oder viele Sonderfälle

Die genannten Tools sind Vorschläge und sollten vor der Umsetzung auf Verfügbarkeit und aktuelle Syntax geprüft werden.

## Gaming

| Idee | Zweck und Nutzen | Aufwand |
|---|---|---|
| Spielmodus-Schalter | Schaltet Animationen, Blur, Schatten und Gaps gemeinsam aus und wieder ein. Weniger GPU-Last und Ablenkung beim Spielen. | klein |
| Automatischer Spielmodus | Erkennt über Hyprlands Event-Socket, dass ein Spiel im Vollbild läuft, und aktiviert den Spielmodus selbst. Man muss nicht mehr daran denken. | mittel |
| VRR-Umschalter | Schaltet Variable Refresh Rate um und meldet den Stand. Hilft gegen Tearing oder Flackern, je nach Spiel. | klein |
| Tearing-Umschalter | Erlaubt Tearing für das fokussierte Spiel. Geringere Eingabeverzögerung bei schnellen Shootern. | mittel |
| Bildwiederholrate wechseln | Wechselt den Monitor zwischen z. B. 60 Hz und dem Maximum. Volle Leistung beim Spielen, sparsamer im Alltag. | klein |
| Nebenmonitore abschalten | Deaktiviert beim Spielen die übrigen Monitore und stellt die Anordnung danach wieder her. Weniger Ablenkung und Last. | mittel |
| Maus im Spielmonitor halten | Verhindert, dass der Zeiger bei mehreren Monitoren aus dem Spiel rutscht. Keine versehentlichen Klicks daneben. | mittel |
| Keybind-Sperre | Wechselt in eine Submap ohne störende Shortcuts, mit einer Taste zum Verlassen. Kein versehentliches Schließen mitten im Match. | klein |
| Spiele-Workspace | Schiebt neue Fenster von Steam, Lutris oder Heroic auf feste Workspaces. Spiele und Launcher landen immer am selben Ort. | klein |
| Spiele-Launcher | Menü (fzf/rofi/wofi) über Steam-, Lutris- und Heroic-Spiele. Direkter Start ohne Launcher-Fenster. | mittel |
| Startoptionen-Profile | Wrapper, der je Spiel Gamescope, MangoHud, GameMode und Umgebungsvariablen setzt. Die Steam-Startoptionen bleiben kurz und zentral pflegbar. | mittel |
| MangoHud-Umschalter | Blendet das Overlay ein oder aus und wechselt zwischen knapp und ausführlich. FPS und Temperaturen nur bei Bedarf. | klein |
| Leistungsprofil-Wechsler | Setzt beim Spielstart das Profil auf `performance` (`powerprofilesctl`) und danach zurück. Stabilere FPS. | klein |
| Instant Replay | Hält mit `gpu-screen-recorder` die letzten Sekunden im Puffer und speichert sie per Taste. Highlights gehen nicht verloren. | mittel |
| Aufnahme-Schalter | Startet und stoppt eine Spielaufnahme mit Ton und zeigt den Status in Waybar. Man sieht, ob gerade aufgenommen wird. | mittel |
| Spiel-Screenshots sortieren | Legt Screenshots je nach aktivem Fenster in Ordner pro Spiel ab. Bilder bleiben auffindbar. | klein |
| Audio-Ausgabe wechseln | Schaltet per Taste zwischen Headset und Lautsprechern und verschiebt laufende Streams. Kein Umweg über den Mixer. | klein |
| Mikrofon-Stummschalter | Globaler Mute mit Benachrichtigung und Waybar-Anzeige. Klarer Status im Voice-Chat. | klein |
| Lautstärke je Fenster | Ändert nur die Lautstärke des fokussierten Programms. Spiel und Voice-Chat lassen sich getrennt regeln. | mittel |
| Nicht-stören beim Spielen | Pausiert Benachrichtigungen (mako/dunst/swaync) und Idle-Sperre, solange ein Spiel läuft. Keine Popups und kein gesperrter Bildschirm beim Controller-Spielen. | mittel |
| Controller-Akkuwarnung | Prüft den Akkustand verbundener Controller und warnt rechtzeitig. Kein leerer Akku mitten im Spiel. | mittel |
| Hängendes Spiel beenden | Beendet den Prozess des fokussierten Fensters samt Kindprozessen nach Rückfrage. Schneller Ausweg bei Abstürzen unter Proton. | klein |
| Spielzeit-Tracker | Protokolliert, wie lange welches Spiel im Fokus war, mit Tages- und Wochenübersicht. Auch für Spiele außerhalb von Steam. | groß |

## Programmieren

| Idee | Zweck und Nutzen | Aufwand |
|---|---|---|
| Projekt-Öffner | Wählt ein Projekt per fzf und öffnet Editor, Terminal und Browser auf festen Workspaces. In Sekunden arbeitsbereit. | mittel |
| Layout-Sitzungen speichern | Speichert die offenen Programme und ihre Workspaces und stellt sie später wieder her. Weitermachen nach einem Neustart. | groß |
| Scratchpad-Terminal | Blendet ein Terminal per Taste über allem ein und aus. Schnelle Befehle, ohne das Layout zu ändern. | klein |
| Terminal im selben Ordner | Öffnet ein neues Terminal im Arbeitsverzeichnis des fokussierten Terminals. Spart wiederholtes `cd`. | klein |
| Keybind-Übersicht | Zeigt alle aktiven Shortcuts aus `hyprctl binds` durchsuchbar an. Nichts mehr in der Config nachschlagen. | mittel |
| Fenster-Inspektor | Zeigt Klasse und Titel eines Fensters und kopiert eine passende Window-Rule. Regeln sind schneller geschrieben. | klein |
| Config-Prüfer | Lädt nach Änderungen die Config neu und meldet Fehler aus `hyprctl configerrors` als Benachrichtigung. Fehler fallen sofort auf. | klein |
| Fenster-Suche | Listet alle offenen Fenster in fzf und springt zum gewählten. Schnell finden bei vielen Workspaces. | klein |
| Fokus-oder-Starten | Springt zu Editor oder Browser, falls offen, und startet ihn sonst. Eine Taste pro Werkzeug. | klein |
| Präsentationsmodus | Vergrößert Schrift oder Zoom, pausiert Benachrichtigungen und hält den Bildschirm wach. Gut für Screensharing und Demos. | mittel |
| Lupe | Zoomt stufenweise an die Mausposition. Hilfreich für UI-Details und beim Vorzeigen von Code. | klein |
| Farbwähler mit Verlauf | Nimmt mit `hyprpicker` eine Farbe auf, kopiert sie als HEX oder RGB und merkt sich die letzten. Praktisch für Frontend-Arbeit. | klein |
| Text aus Bildschirmbereich | Bereich wählen, per OCR (`tesseract`) erkennen und kopieren. Fehlermeldungen aus Bildern oder Videos übernehmen. | klein |
| QR-Code-Leser | Liest einen QR-Code aus einem Bildschirmbereich und kopiert den Inhalt. Test-Links ohne Handy. | klein |
| Zwischenablage-Werkzeuge | Menü zum Formatieren von JSON, Base64, URL-Kodierung, JWT anzeigen und Zeitstempel umrechnen, alles lokal. Keine Daten an Webseiten. | mittel |
| Snippet-Menü | Fügt häufige Befehle und Codebausteine per Suche ein. Weniger Tipparbeit. | mittel |
| Port-Übersicht | Zeigt lauschende Ports mit Prozess und beendet den gewählten. Löst „address already in use“ schnell. | klein |
| Dev-Server-Status | Waybar-Modul, das laufende lokale Server anzeigt und per Klick im Browser öffnet. Vergessene Prozesse werden sichtbar. | mittel |
| Container-Menü | Startet, stoppt und zeigt Logs von Docker- oder Podman-Containern per fzf. Weniger lange Befehle. | mittel |
| Git-Repo-Übersicht | Zeigt für alle Projektordner uncommittete und nicht gepushte Änderungen. Nichts bleibt liegen. | mittel |
| CI- und PR-Anzeige | Waybar-Modul über `gh` für Pipeline-Status und offene Reviews. Kein ständiges Nachsehen im Browser. | mittel |
| Fertig-Benachrichtigung | Meldet, wenn ein langer Build oder Test endet, sofern das Terminal nicht im Fokus ist, und springt auf Wunsch hin. Kein Warten vor dem Terminal. | mittel |
| Doku-Schnellsuche | Fragt Sprache und Suchbegriff ab und öffnet die passende Doku oder `man`-Seite schwebend. Weniger Kontextwechsel. | mittel |
| Fokus-Timer | Pomodoro mit Waybar-Anzeige, der in Fokusphasen Benachrichtigungen pausiert. Hilft, konzentriert zu bleiben. | mittel |

## Gaming und Programmieren gemeinsam

| Idee | Zweck und Nutzen | Aufwand |
|---|---|---|
| Modus-Umschalter | Ein Menü für „Arbeit“ und „Gaming“, das Monitore, Audio, Leistungsprofil, Benachrichtigungen und Programme passend setzt. Ein Schritt statt vieler Einzelschalter. | groß |
| Kompilieren drosseln beim Spielen | Senkt die Priorität laufender Builds, sobald ein Spiel startet. Nebenbei bauen ohne Ruckler. | mittel |
| Ressourcen-Warnung | Meldet hohe RAM- oder GPU-Auslastung und Temperatur samt Verursacher. Probleme fallen auf, bevor das System stockt. | mittel |

## Hinweis zur Umsetzung

Die vorhandenen Scripts nutzen die Lua-Syntax für `hyprctl dispatch` (siehe `toggle-monitor-workspace.sh`). Neue Scripts sollten dazu passen. Viele Beispiele im Netz verwenden noch die alte Syntax (`hyprctl keyword`, `hyprctl dispatch <name> <args>`) und müssen angepasst werden.
