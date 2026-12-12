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
# <<< cooglie-install command <<<
'

add_to_file() {
  file="$1"
  touch "$file"
  if ! grep -Fq "$MARKER" "$file"; then
    printf '%s\n' "$BLOCK" >> "$file"
    echo "Installiert in $file"
  elif ! grep -Fq 'python3 -m pip show' "$file"; then
    # Ergänzt die show-Funktion in einem bereits vorhandenen Installationsblock.
    python3 - "$file" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
s = p.read_text()
needle = '  python3 -m pip install "$@"\n}'
replacement = needle + '\nshow() {\n  python3 -m pip show "$@"\n}'
if needle not in s:
    raise SystemExit("Installationsblock nicht erkannt: " + str(p))
p.write_text(s.replace(needle, replacement, 1))
PY
    echo "show-Befehl ergänzt in $file"
  else
    echo "Bereits vollständig vorhanden in $file"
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
echo "Beispiele: install flask | show flask"
