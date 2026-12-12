#!/bin/sh
set -eu

MARKER="# >>> cooglie-install command >>>"
BLOCK='
# >>> cooglie-install command >>>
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
        continue
    before, remainder = content.split(start, 1)
    if end not in remainder:
        print(f"Fehler: Abschluss-Markierung fehlt in {path}; Datei bleibt unverändert.")
        continue
    _, after = remainder.split(end, 1)
    path.write_text(before.rstrip("\\n") + ("\\n" if before and after.lstrip("\\n") else "") + after.lstrip("\\n"))
    print(f"Entfernt: {path}")
PY
    unset -f install show run uninstall 2>/dev/null || true
    echo "Die install-Kürzel wurden entfernt. Öffne ein neues Terminal."
  else
    python3 -m pip uninstall "$@"
  fi
}
# <<< cooglie-install command <<<
'

add_to_file() {
  file="$1"
  touch "$file"
  if ! grep -Fq "$MARKER" "$file"; then
    printf '%s\\n' "$BLOCK" >> "$file"
    echo "Installiert in $file"
  else
    python3 - "$file" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
s = p.read_text()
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
        continue
    before, remainder = content.split(start, 1)
    if end not in remainder:
        print(f"Fehler: Abschluss-Markierung fehlt in {path}; Datei bleibt unverändert.")
        continue
    _, after = remainder.split(end, 1)
    path.write_text(before.rstrip("\\n") + ("\\n" if before and after.lstrip("\\n") else "") + after.lstrip("\\n"))
    print(f"Entfernt: {path}")
PY
    unset -f install show run uninstall 2>/dev/null || true
    echo "Die install-Kürzel wurden entfernt. Öffne ein neues Terminal."
  else
    python3 -m pip uninstall "$@"
  fi
}
# <<< cooglie-install command <<<"""
before, rest = s.split(start, 1)
_, after = rest.split(end, 1)
p.write_text(before + block + after)
PY
    echo "Aktualisiert in $file"
  fi
}

add_to_file "$HOME/.zshrc"
if [ -n "${BASH_VERSION:-}" ] || [ -f "$HOME/.bashrc" ]; then
  add_to_file "$HOME/.bashrc"
fi

echo
echo "Fertig. Öffne ein neues Terminal oder lade die Konfiguration:"
echo "  source ~/.zshrc"
echo
echo "Beispiele: install flask | show flask | run flask | uninstall flask | uninstall install"
