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
  python3 -m pip uninstall "$@"
}
# <<< cooglie-install command <<<
'

add_to_file() {
  file="$1"
  touch "$file"
  if ! grep -Fq "$MARKER" "$file"; then
    printf '%s\n' "$BLOCK" >> "$file"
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
  python3 -m pip uninstall "$@"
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
echo "Beispiele: install flask | show flask | run flask | uninstall flask"
