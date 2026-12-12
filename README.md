# install

Kleine Terminal-Kürzel für Python und pip.

## Installation

Skript herunterladen, Syntax prüfen und erst danach ausführen:

```bash
curl -fsSL https://raw.githubusercontent.com/cooglie/install/main/install.sh -o /tmp/cooglie-install.sh
sh -n /tmp/cooglie-install.sh && sh /tmp/cooglie-install.sh
source ~/.zshrc
```

Vor jeder Änderung an einer vorhandenen Shell-Konfiguration erstellt das Skript automatisch ein Backup.

## Befehle

```bash
install flask
show flask
run flask
uninstall flask
uninstall install
```

- `install flask` führt `python3 -m pip install flask` aus.
- `show flask` führt `python3 -m pip show flask` aus.
- `run flask` führt `python3 -m flask` aus. Das `-m` musst du nicht selbst schreiben.
- `uninstall flask` führt `python3 -m pip uninstall flask` aus.
- `uninstall install` entfernt nur die vier Terminal-Kürzel aus `.zshrc` und `.bashrc`. Python-Pakete bleiben installiert.

Die Installation kann mehrfach ausgeführt werden: Der markierte Block wird aktualisiert statt dupliziert.

## Voraussetzung

Python 3 und pip. Falls pip fehlt: `python3 -m ensurepip --upgrade`.

## Hinweis

Die Kürzel verwenden bewusst die Namen `install`, `show`, `run` und `uninstall`. Dadurch können gleichnamige Shell-Befehle oder Funktionen überschrieben werden.
