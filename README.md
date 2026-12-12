# cooglie/install

Kleine, kollisionsarme Terminal-Kürzel für **Python und pip**. Aktuelle Version: **1.0.0**.

Alle Befehle beginnen bewusst mit `py`. So werden keine allgemeinen Systembefehle oder vorhandenen Shell-Funktionen wie `install`, `show` oder `run` überschrieben.

## Voraussetzungen

- Python **3.8 oder neuer**
- `pip` für Paketinstallationen
- macOS oder Linux
- Unterstützte Shell: Zsh, Bash oder Fish

## Schnellinstallation (ein Befehl)

**macOS mit Zsh:** Diesen gesamten Befehl ins Terminal kopieren. Er lädt die benötigten Dateien herunter, installiert die Kürzel, aktiviert sie direkt in der aktuellen Sitzung und räumt anschließend die temporären Dateien auf.

~~~bash
tmp="$(mktemp -d)" && { curl -fsSL https://raw.githubusercontent.com/cooglie/install/e1b9795ac75ce53a77b0f95a7ff5491c7ed1300d/install.sh -o "$tmp/install.sh" && curl -fsSL https://raw.githubusercontent.com/cooglie/install/e1b9795ac75ce53a77b0f95a7ff5491c7ed1300d/remove.py -o "$tmp/remove.py" && (cd "$tmp" && sh install.sh) && source ~/.zshrc; result=$?; rm -rf "$tmp"; [ "$result" -eq 0 ]; }
~~~

Danach sind diese Befehle direkt verfügbar:

~~~bash
pyinstall flask
pyshow flask
pyrun flask --help
pyuninstall flask
pyremove
~~~

Der Schnellinstallationsbefehl ist für macOS mit Zsh ausgelegt. Für Bash oder Fish kannst du die ausführliche Installation weiter unten verwenden und anschließend die vom Installer ausgegebene Aktivierungszeile ausführen.

## Manuelle Installation

Die folgenden Schritte laden die beiden benötigten Dateien aus einem fest gepinnten Commit. Damit wird nicht versehentlich ein anderer Stand installiert, wenn sich der Hauptbranch später ändert.

~~~bash
mkdir -p /tmp/cooglie-install
cd /tmp/cooglie-install

curl -fL https://raw.githubusercontent.com/cooglie/install/e1b9795ac75ce53a77b0f95a7ff5491c7ed1300d/install.sh -o install.sh
curl -fL https://raw.githubusercontent.com/cooglie/install/e1b9795ac75ce53a77b0f95a7ff5491c7ed1300d/remove.py -o remove.py
~~~

Skripte vor der Ausführung prüfen:

~~~bash
less install.sh
less remove.py
sh -n install.sh
~~~

Wenn die Prüfung keine Fehlermeldung ausgibt, installieren:

~~~bash
sh install.sh
~~~

Anschließend die vom Installer ausgegebene `source`-Zeile ausführen. Für macOS mit Zsh ist das normalerweise:

~~~bash
source ~/.zshrc
~~~

## Befehle

| Befehl | Funktion |
|---|---|
| `pyinstall flask` | Installiert Flask mit `python3 -m pip install flask`. |
| `pyshow flask` | Zeigt die Paketinformationen mit `python3 -m pip show flask`. |
| `pyrun flask --help` | Startet das Modul mit `python3 -m flask --help`. |
| `pyuninstall flask` | Deinstalliert Flask mit pip. |
| `pyremove` | Entfernt die Kürzel aus der Shell-Konfiguration. |

Du musst bei `pyrun` **kein `-m`** eingeben. Der Befehl ergänzt es automatisch und reicht alle weiteren Argumente an Python weiter.

`pyrun` startet ausschließlich Python-Module. Es ist kein allgemeiner Ersatz für Terminal-Befehle.

Die Kürzel verwenden das gerade über `python3` erreichbare Python. In einer aktivierten virtuellen Umgebung wird daher deren Python-Umgebung verwendet.

## Unterstützte Shells

| Shell | Konfigurationsdatei |
|---|---|
| Zsh | `~/.zshrc` |
| Bash auf macOS | `~/.bash_profile` |
| Bash auf Linux | `~/.bashrc` |
| Fish | `~/.config/fish/conf.d/cooglie-install.fish` |

Der Installer erkennt die Login-Shell anhand der Umgebungsvariable `SHELL`. Diese muss auf die verwendete Login-Shell zeigen. Windows und andere Shells werden derzeit nicht unterstützt.

## Aktualisieren

Lade die beiden Dateien aus dem gewünschten geprüften Commit erneut herunter und führe anschließend `sh install.sh` aus. Ein bereits vorhandener cooglie-Block wird aktualisiert statt ein zweites Mal angelegt. Vorhandene Konfigurationen werden vorher gesichert.

## Entfernen

Führe im Terminal aus:

~~~bash
pyremove
~~~

Der Befehl entfernt nur den markierten cooglie-Block aus der erkannten Shell-Konfiguration und erstellt vorher ein Backup. Die Hilfsdatei liegt lokal unter `~/.local/share/cooglie-install/remove.py`; zum Entfernen ist keine Internetverbindung erforderlich. Öffne danach ein neues Terminal.

## Wenn pip fehlt

Versuche zunächst:

~~~bash
python3 -m ensurepip --upgrade
~~~

Falls das nicht funktioniert, prüfe die Python-Installation. Der Installer installiert Python oder pip nicht selbst.

## Sicherheit und Verhalten

- Vorhandene Shell-Konfigurationen werden vor Änderungen mit Zeitstempel gesichert.
- Änderungen werden zunächst in temporäre Dateien geschrieben und anschließend atomar ersetzt.
- Der Installer prüft Python-Version, Shell-Auswahl, Schreibrechte und die Markierungen des verwalteten Blocks.
- Nur der markierte cooglie-Block wird ersetzt oder entfernt; andere Konfiguration bleibt erhalten.
- Die Deinstallationshilfe wird lokal gespeichert und funktioniert offline.
- Prüfe die Skripte vor der Ausführung, wenn du den Inhalt selbst kontrollieren möchtest.

## Tests (lokal)

Die Tests können lokal ausgeführt werden. Dafür ist keine GitHub-Build- oder Release-Funktion erforderlich.

~~~bash
sh -n install.sh
python3 -m py_compile remove.py tests/test_installer.py
python3 -m unittest discover -s tests -v
~~~

## Projektdateien

- [Changelog](CHANGELOG.md)
- [MIT-Lizenz](LICENSE)
- [Installer](install.sh)
- [Deinstallationshilfe](remove.py)
- Version: **1.0.0**
