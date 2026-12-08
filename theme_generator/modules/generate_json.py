import json
import os
import sys


class JsonGenerator:
    def __init__(self, config_dir: str, templates_dir: str):
        self.config_dir = config_dir
        self.templates_dir = templates_dir

    def _create_content(self, filename: str) -> dict[str, str]:
        template = os.path.join(self.templates_dir, filename)
        content = dict()

        if not os.path.isfile(template):
            print(f"[!] ERROR - {template}: file not found", file=sys.stderr)
            return content

        try:
            with open(template, 'r', encoding="UTF-8") as f:
                j = json.load(f)
        except IOError:
            print(f"[!] ERROR - unable to read {template}", file=sys.stderr)
            return {}

        for k, v in j.items():
            pass  # TODO: implement

        return content

    def _pywalfox(self) -> bool:
        filename = "pywalfox.json"
        output_path = os.path.join(self.path, filename)
        content = self._create_content(filename)

        if not content:
            return False

        try:
            with open(output_path, 'w', encoding="UTF-8") as f:
                json.dump(content, f)
        except IOError:
            print(f"[!] ERROR - unable to write {filename}", file=sys.stderr)
            return False

        return True

    def _code(self) -> bool:
        filename = "code.json"
        output_path = os.path.join(self.path, filename)
        content = self._create_content(filename)

        if not content:
            return False

        try:
            with open(output_path, 'w', encoding="UTF-8") as f:
                json.dump(content, f)
        except IOError:
            print(f"[!] ERROR - unable to write {filename}", file=sys.stderr)
            return False

        return True

    def _zed(self) -> bool:
        filename = "zed.json"
        output_path = os.path.join(self.path, filename)
        content = self._create_content(filename)

        if not content:
            return False

        try:
            with open(output_path, 'w', encoding="UTF-8") as f:
                json.dump(content, f)
        except IOError:
            print(f"[!] ERROR - unable to write {filename}", file=sys.stderr)
            return False

        return True

    def generate(self, theme_name: str, colors: dict[str, str]) -> bool:
        self.theme_name = theme_name
        self.colors = colors
        self.path = os.path.join(self.config_dir, theme_name, "colorschemes")

        pywalfox = self._pywalfox()
        code = self._code()
        zed = self._zed()

        return pywalfox and code and zed
