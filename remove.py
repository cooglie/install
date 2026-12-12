#!/usr/bin/env python3
"""Remove only the cooglie-install block from the supported shell config."""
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
HOME = Path.home()

def targets():
    shell = Path(os.environ.get("SHELL", "")).name
    if shell == "zsh":
        return [HOME / ".zshrc"]
    if shell == "bash":
        return [HOME / (".bash_profile" if sys.platform == "darwin" else ".bashrc")]
    if shell == "fish":
        return [HOME / ".config/fish/conf.d/cooglie-install.fish"]
    return [HOME / ".zshrc", HOME / ".bashrc", HOME / ".bash_profile",
            HOME / ".config/fish/conf.d/cooglie-install.fish"]

def atomic_write(path, content, mode):
    fd, name = tempfile.mkstemp(prefix=".cooglie-remove-", dir=str(path.parent))
    tmp = Path(name)
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as stream:
            stream.write(content)
            stream.flush()
            os.fsync(stream.fileno())
        os.chmod(tmp, mode)
        os.replace(tmp, path)
    finally:
        tmp.unlink(missing_ok=True)

def main():
    found = False
    for path in targets():
        if not path.exists():
            continue
        try:
            old = path.read_text(encoding="utf-8")
            if START not in old:
                continue
            if old.count(START) != 1 or old.count(END) != 1:
                raise ValueError("Markierungen fehlen oder sind mehrfach vorhanden; Datei bleibt unverändert.")
            before, rest = old.split(START, 1)
            _, after = rest.split(END, 1)
            new = before.rstrip("\n") + ("\n" if before and after.lstrip("\n") else "") + after.lstrip("\n")
            backup = path.with_name(path.name + ".cooglie-backup-" + STAMP)
            shutil.copy2(path, backup)
            atomic_write(path, new, stat.S_IMODE(path.stat().st_mode))
            print(f"Entfernt: {path}")
            print(f"Backup: {backup}")
            found = True
        except Exception as exc:
            print(f"Fehler bei {path}: {exc}", file=sys.stderr)
            return 1
    if not found:
        print("Keine installierte cooglie-install-Konfiguration gefunden.")
    data = HOME / ".local/share/cooglie-install/remove.py"
    try:
        data.unlink(missing_ok=True)
        if data.parent.exists() and not any(data.parent.iterdir()):
            data.parent.rmdir()
    except OSError as exc:
        print(f"Warnung: Deinstallationshilfe konnte nicht entfernt werden: {exc}", file=sys.stderr)
        return 1
    print("Entfernung abgeschlossen. Öffne ein neues Terminal.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
