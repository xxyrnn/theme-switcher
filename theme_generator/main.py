import json
import os
import sys

from modules.generate_json import JsonGenerator

CONFIG_DIR = os.getenv(
    "XDG_CONFIG_HOME",
    os.path.join(os.getenv("HOME"), ".config")
)


def load_themes() -> dict[str, dict[str, str]]:
    COLORS_FILE = os.path.join(CONFIG_DIR, "themes", "colors.json")

    try:
        with open(COLORS_FILE, 'r', encoding="UTF-8") as f:
            themes = json.load(f)
    except IOError:
        print("[!] ERROR - unable to open colors file", file=sys.stderr)
        exit(1)

    return themes


if __name__ == "__main__":
    if not os.path.isdir(CONFIG_DIR):
        print("[!] ERROR - unable to find config directory", file=sys.stderr)
        exit(1)

    TEMPLATES_DIR = os.path.join(CONFIG_DIR, "themes", "theme_generator", "templates")

    if not os.path.isdir(TEMPLATES_DIR):
        print(f"[!] ERROR - {TEMPLATES_DIR}: directory not found", file=sys.stderr)
        exit(1)

    THEMES = load_themes()

    # generators
    json_generator = JsonGenerator(CONFIG_DIR, TEMPLATES_DIR)

    for theme_name, colors in THEMES.items():
        print("[*] Generating colorschemes for theme", theme_name)

        # json
        ok = json_generator.generate(theme_name, colors)

        if not ok:
            print("[!] ERROR - unable to generate JSON colorschemes", file=sys.stderr)
            exit(1)

        print("[*] JSON colorschemes successfully generated")
