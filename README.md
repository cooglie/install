# cooglie/install

Kleine, kollisionsarme Terminal-Kürzel für Python und pip. Version **1.0.0**. Die Befehle verwenden bewusst das Präfix py, damit Systemprogramme und vorhandene Shell-Funktionen wie install nicht überschrieben werden.

## Installation

Die Anleitung lädt beide benötigten Dateien aus einem **fest gepinnten Git-Commit** herunter. Dadurch ändert sich der installierte Stand nicht unbemerkt, wenn main später aktualisiert wird. Du kannst die Skripte vor der Ausführung öffnen und prüfen.

~~~bash
mkdir -p /tmp/cooglie-install
cd /tmp/cooglie-install

curl -fL https://raw.githubusercontent.com/cooglie/install/e1b9795ac75ce53a77b0f95a7ff5491c7ed1300d/install.sh -o install.sh
curl -fL https://raw.githubusercontent.com/cooglie/install/4148cd05491123de1f96edd84d330bd1a7a/remove.py -o remove.py

less install.sh
less remove.py

sh -n install.sh && sh install.sh
~~~

Danach die von der Installation ausgegebene source-Zeile ausführen. Für macOS mit Zsh ist das normalerweise:

~~~bash
source ~/.zshrc
~~~

## Befehle

| Befehl | Wirkung |
|---|---|
| pyinstall flask | Installiert Flask über python3 -m pip install flask. |
| pyshow flask | Zeigt Paketinformationen über python3 -m pip show flask. |
| pyrun flask --help | Startet ein Python-Modul über python3 -m und reicht Argumente weiter. |
| pyuninstall flask | Deinstalliert Flask über pip. |
| pyremove | Entfernt die Shell-Kürzel aus der Konfiguration. |

pyrun führt Python-Module aus, keine beliebigen Terminal-Befehle. Die Kürzel verwenden das aktive python3; in einer aktivierten virtuellen Umgebung also deren Python-Umgebung.

## Unterstützte Shells und Systeme

- macOS und Linux
- Zsh: ~/.zshrc
- Bash: macOS ~/.bash_profile, Linux ~/.bashrc
- Fish: ~/.config/fish/conf.d/cooglie-install.fish

Die Installationsroutine erkennt die Login-Shell über die Umgebungsvariable SHELL. Wenn diese nicht auf die verwendete Shell zeigt, muss sie vor dem Start korrekt gesetzt werden. Andere Shells und Windows werden derzeit nicht unterstützt.

## Sicherheit und Änderungen

- Vorhandene Konfigurationsdateien werden vor jeder Änderung mit Zeitstempel gesichert.
- Änderungen werden zuerst in temporäre Dateien geschrieben und anschließend mit atomarem Ersetzen übernommen.
- Die Installation prüft Python 3.8+, Shell-Auswahl, Schreibrechte und die Integrität der Markierungen.
- Nur der markierte cooglie-Block wird ersetzt oder entfernt; andere Konfiguration bleibt erhalten.
- pyremove nutzt eine lokal installierte Python-Hilfsdatei. Zum Entfernen ist daher keine erneute Internetverbindung erforderlich.
- Die Installationsdateien werden aus einem unveränderlichen Commit geladen. Prüfe den Skriptinhalt vor dem Ausführen, wenn du ihn selbst kontrollieren möchtest.

## Aktualisieren

Lade die Dateien aus dem gewünschten geprüften Commit herunter und führe sh install.sh erneut aus. Die vorhandenen Kürzel werden aktualisiert, nicht dupliziert. Vorher wird erneut ein Backup erstellt.

## pip fehlt?

~~~bash
python3 -m ensurepip --upgrade
~~~

## Entwicklung und Tests

Die automatisierten Tests prüfen Installation, Aktualisierung, Backup und Entfernung. GitHub Actions führt sie auf Ubuntu und macOS aus.

~~~bash
sh -n install.sh
python3 -m py_compile remove.py tests/test_installer.py
python3 -m unittest discover -s tests -v
~~~

## Projektdateien

- [Changelog](CHANGELOG.md)
- [MIT-Lizenz](LICENSE)
- Version: 1.0.0
