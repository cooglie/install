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
run thonny
run rich
run mein_script
```

- `install [paket]` führt `python3 -m pip install [paket]` aus.
- `show [paket]` führt `python3 -m pip show [paket]` aus.
- `run [modul]` führt `python3 -m [modul]` aus. Das `-m` musst du nicht selbst schreiben.

Beispiel: `run thonny` startet Thonny, sofern es in der verwendeten Python-Umgebung installiert ist. Nicht jedes Python-Paket lässt sich als Modul starten.

## Voraussetzung

Python 3 und pip. Falls pip fehlt: `python3 -m ensurepip --upgrade`.

Das Installationsskript ergänzt oder aktualisiert die Einträge in der Shell-Konfiguration, ohne sie bei erneutem Aufruf zu duplizieren.
