#!/bin/sh
set -eu

python3 - <<'PY_REMOVE'
from pathlib import Path

start = "# >>> cooglie-install command >>>"
end = "# <<< cooglie-install command <<<"

for name in (".zshrc", ".bashrc"):
    path = Path.home() / name
    if not path.exists():
        continue
    old = path.read_text()
    if start not in old:
        continue
    before, rest = old.split(start, 1)
    if end not in rest:
        raise SystemExit(f"Fehler: Abschluss-Markierung fehlt in {path}; Datei bleibt unverändert.")
    _, after = rest.split(end, 1)
    new = before.rstrip("\\n") + ("\\n" if before and after.lstrip("\\n") else "") + after.lstrip("\\n")
    path.write_text(new)
    print(f"Entfernt: {path}")
PY_REMOVE
