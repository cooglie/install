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
uninstall
```

- `install flask` führt `python3 -m pip install flask` aus.
- `show flask` führt `python3 -m pip show flask` aus.
- `run flask` führt `python3 -m flask` aus. Das `-m` musst du nicht selbst schreiben.
- `uninstall` entfernt alle vier Kürzel aus `~/.zshrc` und `~/.bashrc`.

Das Installationsskript ergänzt oder aktualisiert den Installationsblock, ohne ihn bei erneutem Aufruf zu duplizieren.

## Voraussetzung

Python 3 und pip. Falls pip fehlt: `python3 -m ensurepip --upgrade`.
