#!/bin/sh
set -eu

python3 - <<'PY'
from pathlib import Path

start = "# >>> cooglie-install command >>>"
end = "# <<< cooglie-install command <<<"

block = r"""# >>> cooglie-install command >>>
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
    python3 -c 'from pathlib import Path
start = "# >>> cooglie-install command >>>"
end = "# <<< cooglie-install command <<<"
for name in (".zshrc", ".bashrc"):
    p = Path.home() / name
    if not p.exists():
        continue
    s = p.read_text()
    if start not in s:
        continue
    before, rest = s.split(start, 1)
    if end not in rest:
        print(f"Fehler: Abschluss-Markierung fehlt in {p}; Datei bleibt unverändert.")
        continue
    _, after = rest.split(end, 1)
    p.write_text(before.rstrip("\n") + ("\n" if before and after.lstrip("\n") else "") + after.lstrip("\n"))
    print(f"Entfernt: {p}")'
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
        new = old.rstrip("\n") + ("\n\n" if old else "") + block + "\n"
        print(f"Installiert in {path}")
    path.write_text(new)
PY

echo
echo "Fertig. Öffne ein neues Terminal oder lade die Konfiguration:"
echo "  source ~/.zshrc"
echo
echo "Beispiele: install flask | show flask | run flask | uninstall flask | uninstall install"
