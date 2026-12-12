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
uninstall install
```

- `install flask` führt `python3 -m pip install flask` aus.
- `show flask` führt `python3 -m pip show flask` aus.
- `run flask` führt `python3 -m flask` aus. Das `-m` musst du nicht selbst schreiben.
- `uninstall flask` führt `python3 -m pip uninstall flask` aus und entfernt Flask.
- `uninstall install` entfernt die Terminal-Kürzel `install`, `show`, `run` und `uninstall` aus deiner Shell-Konfiguration. Andere Python-Pakete bleiben installiert.

Das Installationsskript ergänzt oder aktualisiert den Installationsblock, ohne ihn bei erneutem Aufruf zu duplizieren.

## Voraussetzung

Python 3 und pip. Falls pip fehlt: `python3 -m ensurepip --upgrade`.
