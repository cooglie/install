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
```

- `install flask` führt `python3 -m pip install flask` aus.
- `show flask` führt `python3 -m pip show flask` aus.
- `run flask` führt `python3 -m flask` aus. Das `-m` musst du nicht selbst schreiben.

Das Installationsskript ergänzt oder aktualisiert die Einträge in der Shell-Konfiguration, ohne sie bei erneutem Aufruf zu duplizieren.

## Voraussetzung

Python 3 und pip. Falls pip fehlt: `python3 -m ensurepip --upgrade`.
