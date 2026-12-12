#!/bin/sh
set -eu

python3 - <<'PY_INSTALLER'
from pathlib import Path

start = "# >>> cooglie-install command >>>"
end = "# <<< cooglie-install command <<<"

block = """# >>> cooglie-install command >>>
install() {
  python3 -m pip install "$@"
}
show() {
  python3 -m pip show "$@"
}
run() {
  python3 -m "$@"
}
uninstall() {
  if [ "${1:-}" = "install" ]; then
    curl -fsSL "https://raw.githubusercontent.com/cooglie/install/main/uninstall.sh" | sh
    unset -f install show run uninstall 2>/dev/null || true
    echo "Die install-Kürzel wurden entfernt. Öffne ein neues Terminal."
  else
    python3 -m pip uninstall "$@"
  fi
}
# <<< cooglie-install command <<<"""

for name in (".zshrc", ".bashrc"):
    path = Path.home() / name
    if name == ".bashrc" and not path.exists():
        continue
    old = path.read_text() if path.exists() else ""
    if start in old:
        before, rest = old.split(start, 1)
        if end not in rest:
            raise SystemExit(f"Fehler: Abschluss-Markierung fehlt in {path}; Datei bleibt unverändert.")
        _, after = rest.split(end, 1)
        new = before + block + after
        print(f"Aktualisiert in {path}")
    else:
        new = old.rstrip("\\n") + ("\\n\\n" if old else "") + block + "\\n"
        print(f"Installiert in {path}")
    path.write_text(new)
PY_INSTALLER

echo
echo "Fertig. Lade die Konfiguration mit: source ~/.zshrc"
echo "Beispiele: install flask | show flask | run flask | uninstall flask | uninstall install"
