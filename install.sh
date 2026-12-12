#!/bin/sh
set -eu

fail() { printf 'Fehler: %s\n' "$*" >&2; exit 1; }

command -v python3 >/dev/null 2>&1 || fail "Python 3 wurde nicht gefunden. Installiere Python 3 und starte das Skript erneut."
python3 -c 'import sys; raise SystemExit(0 if sys.version_info >= (3,8) else 1)' || fail "Benötigt Python 3.8 oder neuer."

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REMOVE_SOURCE="$SCRIPT_DIR/remove.py"
[ -f "$REMOVE_SOURCE" ] || fail "remove.py fehlt. Lade das vollständige Repository herunter; nicht nur install.sh."

python3 - "$REMOVE_SOURCE" <<'PY_INSTALLER'
from datetime import datetime
from pathlib import Path
import os
import shutil
import stat
import sys
import tempfile

START = "# >>> cooglie-install command >>>"
END = "# <<< cooglie-install command <<<"
STAMP = datetime.now().strftime("%Y%m%d-%H%M%S")
REMOVE_SOURCE = Path(sys.argv[1])

shell = Path(os.environ.get("SHELL", "")).name
home = Path.home()
if shell == "zsh":
    targets = [home / ".zshrc"]
    kind = "posix"
elif shell == "bash":
    targets = [home / (".bash_profile" if sys.platform == "darwin" else ".bashrc")]
    kind = "posix"
elif shell == "fish":
    targets = [home / ".config/fish/conf.d/cooglie-install.fish"]
    kind = "fish"
else:
    raise SystemExit(f"Fehler: Nicht unterstützte oder unbekannte Shell ({shell or 'unbekannt'}). Unterstützt: zsh, bash, fish. SHELL muss auf die aktive Login-Shell zeigen.")

posix_block = '''# >>> cooglie-install command >>>
pyinstall() { python3 -m pip install "$@"; }
pyshow() { python3 -m pip show "$@"; }
pyrun() { python3 -m "$@"; }
pyuninstall() { python3 -m pip uninstall "$@"; }
pyremove() { python3 "$HOME/.local/share/cooglie-install/remove.py"; }
# <<< cooglie-install command <<<'''

fish_block = '''# >>> cooglie-install command >>>
function pyinstall
    python3 -m pip install $argv
end
function pyshow
    python3 -m pip show $argv
end
function pyrun
    python3 -m $argv
end
function pyuninstall
    python3 -m pip uninstall $argv
end
function pyremove
    python3 "$HOME/.local/share/cooglie-install/remove.py"
end
# <<< cooglie-install command <<<'''

block = fish_block if kind == "fish" else posix_block
plans = []
for path in targets:
    try:
        path.parent.mkdir(parents=True, exist_ok=True)
        old = path.read_text(encoding="utf-8") if path.exists() else ""
        if old.count(START) != old.count(END) or old.count(START) > 1:
            raise ValueError(f"{path}: Markierungen fehlen oder sind mehrfach vorhanden.")
        if START in old:
            before, rest = old.split(START, 1)
            _, after = rest.split(END, 1)
            new = before + block + after
        else:
            new = old.rstrip("\n") + ("\n\n" if old else "") + block + "\n"
        mode = stat.S_IMODE(path.stat().st_mode) if path.exists() else 0o600
        if path.exists() and not os.access(path, os.W_OK):
            raise PermissionError(f"{path} ist nicht beschreibbar.")
        plans.append((path, old, new, mode))
    except Exception as exc:
        raise SystemExit(f"Fehler beim Prüfen von {path}: {exc}")

data_dir = home / ".local/share/cooglie-install"
try:
    data_dir.mkdir(parents=True, exist_ok=True)
    helper_tmp = data_dir / f"remove.py.tmp-{os.getpid()}"
    shutil.copyfile(REMOVE_SOURCE, helper_tmp)
    os.chmod(helper_tmp, 0o600)
    os.replace(helper_tmp, data_dir / "remove.py")
except Exception as exc:
    raise SystemExit(f"Fehler beim Installieren der Deinstallationshilfe: {exc}")

staged = []
try:
    for path, old, new, mode in plans:
        if old == new:
            print(f"Bereits aktuell: {path}")
            continue
        fd, tmp_name = tempfile.mkstemp(prefix=".cooglie-", dir=str(path.parent))
        tmp = Path(tmp_name)
        with os.fdopen(fd, "w", encoding="utf-8") as stream:
            stream.write(new)
            stream.flush()
            os.fsync(stream.fileno())
        os.chmod(tmp, mode)
        staged.append((path, tmp, old, mode))
    for path, tmp, old, mode in staged:
        if path.exists():
            backup = path.with_name(path.name + ".cooglie-backup-" + STAMP)
            shutil.copy2(path, backup)
            print(f"Backup: {backup}")
        os.replace(tmp, path)
        print(f"Installiert: {path}")
except Exception as exc:
    for _, tmp, _, _ in staged:
        try:
            tmp.unlink(missing_ok=True)
        except OSError:
            pass
    raise SystemExit(f"Installation abgebrochen: {exc}")
PY_INSTALLER

printf '\nFertig. Aktiviere die Kürzel mit dem passenden Befehl:\n'
case "$(basename "${SHELL:-}")" in
  zsh)  printf '  source ~/.zshrc\n' ;;
  bash) if [ "$(uname -s)" = Darwin ]; then printf '  source ~/.bash_profile\n'; else printf '  source ~/.bashrc\n'; fi ;;
  fish) printf '  source ~/.config/fish/conf.d/cooglie-install.fish\n' ;;
esac
printf 'Befehle: pyinstall flask | pyshow flask | pyrun flask --help | pyuninstall flask | pyremove\n'
