import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
INSTALLER = ROOT / "install.sh"
REMOVER = ROOT / "remove.py"

class InstallerTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.home = Path(self.temp.name)
        self.bin = self.home / "repo"
        self.bin.mkdir()
        shutil.copy2(INSTALLER, self.bin / "install.sh")
        shutil.copy2(REMOVER, self.bin / "remove.py")
        self.env = os.environ.copy()
        self.env.update({"HOME": str(self.home), "SHELL": "/bin/zsh"})

    def tearDown(self):
        self.temp.cleanup()

    def run_installer(self):
        return subprocess.run(["sh", str(self.bin / "install.sh")],
                              env=self.env, text=True, capture_output=True)

    def test_install_update_backup_and_remove(self):
        config = self.home / ".zshrc"
        config.write_text("# existing config\n")
        first = self.run_installer()
        self.assertEqual(first.returncode, 0, first.stderr)
        content = config.read_text()
        self.assertIn("pyinstall()", content)
        self.assertIn("pyremove()", content)
        self.assertTrue(list(self.home.glob(".zshrc.cooglie-backup-*")))

        second = self.run_installer()
        self.assertEqual(second.returncode, 0, second.stderr)
        self.assertEqual(config.read_text().count("# >>> cooglie-install command >>>"), 1)

        result = subprocess.run(["python3", str(self.home / ".local/share/cooglie-install/remove.py")],
                                env=self.env, text=True, capture_output=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(config.read_text(), "# existing config\n")

    def test_bash_and_fish_targets(self):
        for shell, expected in (("/bin/bash", ".bash_profile" if os.sys.platform == "darwin" else ".bashrc"),
                                ("/usr/bin/fish", ".config/fish/conf.d/cooglie-install.fish")):
            env = self.env.copy()
            env["SHELL"] = shell
            result = subprocess.run(["sh", str(self.bin / "install.sh")],
                                    env=env, text=True, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertTrue((self.home / expected).exists())

if __name__ == "__main__":
    unittest.main()
