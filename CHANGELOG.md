# Changelog

## 1.0.0 — 2026-12-12

- Added `pyinstall`, `pyshow`, `pyrun`, `pyuninstall` and `pyremove` to avoid generic command-name collisions.
- Added Zsh, Bash and Fish configuration support.
- Detect the login shell and update only its appropriate startup file.
- Back up existing configuration and write changes through temporary files plus atomic replacement.
- Added a local, offline-capable removal helper.
- Added clearer prerequisite, permission and marker validation errors.
- Added automated lifecycle tests and GitHub Actions on macOS and Ubuntu.
- Added MIT license.
