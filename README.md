# install

Kleine macOS-Terminalbefehle für pip.

```bash
curl -fsSL https://raw.githubusercontent.com/cooglie/install/main/install.sh | bash
source ~/.zshrc
```

Nach der Installation kannst du schreiben:

```bash
install flask
install requests numpy
show flask
show requests
```

Das entspricht:

```bash
python3 -m pip install flask
python3 -m pip install requests numpy
python3 -m pip show flask
python3 -m pip show requests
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

Das Skript ergänzt die Shell-Konfiguration idempotent und aktualisiert auch einen bereits vorhandenen Installationsblock.
