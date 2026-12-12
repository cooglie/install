#!/bin/sh
set -eu

MARKER="# >>> cooglie-install command >>>"
BLOCK='
# >>> cooglie-install command >>>
install() {
  python3 -m pip install "$@"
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
    echo "Bereits vorhanden in $file"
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
echo "Danach z. B.: install flask"
