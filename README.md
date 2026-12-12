# install

Kleine Terminal-Kürzel für Python und pip. Das Projekt ersetzt wiederholte Eingaben wie `python3 -m pip install` durch kurze Befehle.

## Installation

Skript zuerst herunterladen, Syntax prüfen und danach ausführen:

```bash
curl -fsSL https://raw.githubusercontent.com/cooglie/install/main/install.sh -o /tmp/cooglie-install.sh
sh -n /tmp/cooglie-install.sh && sh /tmp/cooglie-install.sh
source ~/.zshrc
```

Das Skript richtet die Kürzel für Zsh (macOS-Standard) und – falls vorhanden – Bash ein. Vor Änderungen an vorhandenen Konfigurationsdateien wird automatisch eine Sicherungskopie mit Zeitstempel erstellt.

## Befehle

```bash
install flask
show flask
run flask
uninstall flask
uninstall install
```

| Befehl | Wirkung |
|---|---|
| `install flask` | Installiert Flask mit `python3 -m pip install flask`. |
| `show flask` | Zeigt Paketinformationen mit `python3 -m pip show flask`. |
| `run flask` | Startet das Modul mit `python3 -m flask`. Weitere Argumente werden weitergegeben, z. B. `run flask --help`. |
| `uninstall flask` | Entfernt Flask mit `python3 -m pip uninstall flask`. |
| `uninstall install` | Entfernt die vier Kürzel aus der Shell-Konfiguration. Python-Pakete bleiben installiert. |

**Wichtig:** `run` führt Python-Module über `python3 -m` aus – keine beliebigen Terminal-Befehle.

## Aktualisieren

Führe den Installationsabschnitt erneut aus. Der markierte Konfigurationsblock wird ersetzt und nicht mehrfach angehängt. Vorhandene Shell-Konfigurationen werden vorher gesichert.

## Deinstallation

`uninstall install` lädt das Deinstallationsskript aus diesem GitHub-Repository herunter und entfernt ausschließlich den markierten Kürzel-Block aus `.zshrc` und `.bashrc`. Dafür ist eine Internetverbindung erforderlich.

## Voraussetzungen

- Python 3
- pip
- macOS oder eine andere Unix-Shell mit Zsh oder Bash
- Für Installation und Deinstallation: Internetverbindung

Falls pip fehlt, kannst du versuchen:

```bash
python3 -m ensurepip --upgrade
```

## Hinweise

- Die Befehle heißen bewusst `install`, `show`, `run` und `uninstall`. Gleichnamige Shell-Befehle oder Funktionen können dadurch überschrieben werden.
- Die Kürzel verwenden das aktive `python3`. In einer aktivierten virtuellen Umgebung verwenden sie daher deren Python-Umgebung.
- Das Skript verändert nur den eigenen, durch Markierungen begrenzten Abschnitt der Shell-Konfiguration.
