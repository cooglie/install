#!/bin/sh
set -eu

python3 - <<'PY'
from pathlib import Path

start = "# >>> cooglie-install command >>>"
end = "# <<< cooglie-install command <<<"

for name in (".zshrc", ".bashrc"):
    path = Path.home() / name
    if not path.exists():
        continue

    content = path.read_text()
    if start not in content:
        print(f"Nicht gefunden: {path}")
        continue

    before, remainder = content.split(start, 1)
    if end not in remainder:
        print(f"Fehler: Abschluss-Markierung fehlt in {path}; Datei bleibt unverändert.")
        continue

    _, after = remainder.split(end, 1)
    updated = before.rstrip("\n") + ("\n" if before and after.lstrip("\n") else "") + after.lstrip("\n")
    path.write_text(updated)
    print(f"Entfernt: {path}")

print("\nFertig. Öffne ein neues Terminal oder lade die Konfiguration neu:")
print("  source ~/.zshrc")
PY
