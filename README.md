# install

Kleine Terminal-Kürzel für Python und pip.

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/cooglie/install/main/install.sh | bash
source ~/.zshrc
```

## Befehle

```bash
install flask
show flask
run flask
uninstall flask
```

- `install flask` führt `python3 -m pip install flask` aus.
- `show flask` führt `python3 -m pip show flask` aus.
- `run flask` führt `python3 -m flask` aus. Das `-m` musst du nicht selbst schreiben.
- `uninstall flask` führt `python3 -m pip uninstall flask` aus und entfernt Flask.

Das Installationsskript ergänzt oder aktualisiert den Installationsblock, ohne ihn bei erneutem Aufruf zu duplizieren.

## Deinstallation der Kürzel

Wenn du die Terminal-Kürzel selbst entfernen möchtest:

```bash
curl -fsSL https://raw.githubusercontent.com/cooglie/install/main/uninstall.sh | bash
source ~/.zshrc
```

Der Befehl `uninstall-install` ist dafür nicht nötig: Das separate Skript entfernt ausschließlich den von diesem Projekt eingefügten Block aus `~/.zshrc` und `~/.bashrc`. Python-Pakete wie Flask bleiben installiert.

## Voraussetzung

Python 3 und pip. Falls pip fehlt: `python3 -m ensurepip --upgrade`.
