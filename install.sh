#!/bin/sh
set -eu

python3 - "$HOME/.zshrc" "$HOME/.bashrc" <<'PY'
import pathlib
import sys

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
  for file in "$HOME/.zshrc" "$HOME/.bashrc"; do
    [ -f "$file" ] || continue
    sed '/^# >>> cooglie-install command >>>$/,/^# <<< cooglie-install command <<<$/{d;}' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
  done
  unset -f install show run uninstall 2>/dev/null || true
  echo "cooglie/install wurde entfernt. Starte das Terminal neu."
}
# <<< cooglie-install command <<<"""

for name in dict.fromkeys(sys.argv[1:]):
    path = pathlib.Path(name)
    old = path.read_text() if path.exists() else ""
    if start in old and end in old:
        before, rest = old.split(start, 1)
        _, after = rest.split(end, 1)
        new = before + block + after
        action = "Aktualisiert"
    else:
        new = old.rstrip() + "\n\n" + block + "\n"
        action = "Installiert"
    if new != old:
        path.write_text(new)
        print(f"{action} in {path}")
    else:
        print(f"Bereits aktuell: {path}")
PY

echo
echo "Fertig. Lade die Konfiguration neu:"
echo "  source ~/.zshrc"
echo
echo "Beispiele: install flask | show flask | run flask | uninstall"
