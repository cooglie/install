# install

Ein kleiner macOS-Terminalbefehl für pip.

Nach der Installation kannst du schreiben:

```bash
install flask
install requests numpy
```

Das entspricht:

```bash
python3 -m pip install flask
python3 -m pip install requests numpy
```

## Installation

Im macOS-Terminal ausführen:

```bash
curl -fsSL https://raw.githubusercontent.com/cooglie/install/main/install.sh | bash
```

Danach ein neues Terminal öffnen oder `source ~/.zshrc` ausführen.

## Voraussetzungen

- Python 3
- pip (bei Bedarf vorher: `python3 -m ensurepip --upgrade`)

Das Skript ergänzt die Shell-Konfiguration idempotent; ein erneuter Aufruf erzeugt keinen doppelten Eintrag.
