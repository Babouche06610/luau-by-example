#!/usr/bin/env python3
"""Runs every lesson and writes README.md and README.fr.md.

    python3 build.py          write the files
    python3 build.py --check  fail if they are out of date (used by CI)

Needs the `luau` command: https://github.com/luau-lang/luau/releases
Set LUAU=/path/to/luau if it isn't in your PATH.
"""
import os
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).parent
LUAU = os.environ.get("LUAU", "luau")

TEXT = {
    "en": {
        "file": "README.md",
        "output": "Output",
        "roblox": "Then, on Roblox",
        "roblox_intro": "These need Roblox Studio, so unlike the lessons above they are **not** run automatically.",
        "lessons": "Lessons",
    },
    "fr": {
        "file": "README.fr.md",
        "output": "Résultat",
        "roblox": "Ensuite, sur Roblox",
        "roblox_intro": "Ces scripts ont besoin de Roblox Studio : contrairement aux leçons, ils ne sont **pas** exécutés automatiquement.",
        "lessons": "Leçons",
    },
}


def parse(path):
    text = path.read_text(encoding="utf-8")
    strict, head, code = re.match(r"(--!strict\n)?--\[\[\n(.*?)\n\]\]\n\n(.*)", text, re.S).groups()
    field = lambda name: re.search(rf"^{name}: (.*)$", head, re.M).group(1)
    return {
        "path": path.relative_to(ROOT).as_posix(),
        "title": {"en": field("title"), "fr": field("titre")},
        "text": {"en": field("en"), "fr": field("fr")},
        "code": (strict or "") + code.rstrip(),
    }


def run(path):
    done = subprocess.run([LUAU, str(path)], capture_output=True, text=True, timeout=20)
    if done.returncode != 0:
        sys.exit(f"{path} failed:\n{done.stdout}{done.stderr}")
    return done.stdout.rstrip()


def build(lang, lessons, scripts):
    words = TEXT[lang]
    intro = (ROOT / f"intro.{lang}.md").read_text(encoding="utf-8").rstrip()
    out = [intro, "", f"## {words['lessons']}", ""]
    for n, lesson in enumerate(lessons, 1):
        out.append(f"{n}. [{lesson['title'][lang]}](#l{n})")
    out.append("")
    for n, lesson in enumerate(lessons, 1):
        out += [
            f'<a id="l{n}"></a>', "", f"### {n}. {lesson['title'][lang]}", "", lesson["text"][lang], "",
            "```lua", lesson["code"], "```", "",
            f"<details><summary>{words['output']}</summary>", "", "```text", lesson["output"], "```", "", "</details>", "",
        ]
    out += [f"## {words['roblox']}", "", words["roblox_intro"], ""]
    for script in scripts:
        out += [f"### {script['title'][lang]}", "", script["text"][lang], "", "```lua", script["code"], "```", ""]
    out.append((ROOT / f"outro.{lang}.md").read_text(encoding="utf-8").rstrip())
    return "\n".join(out) + "\n"


def main():
    lessons = []
    for path in sorted((ROOT / "lessons").glob("*.luau")):
        lesson = parse(path)
        lesson["output"] = run(path)
        lessons.append(lesson)
    scripts = [parse(p) for p in sorted((ROOT / "roblox").glob("*.luau"))]
    stale = []
    for lang, words in TEXT.items():
        target, text = ROOT / words["file"], build(lang, lessons, scripts)
        if "--check" in sys.argv:
            if not target.exists() or target.read_text(encoding="utf-8") != text:
                stale.append(words["file"])
        else:
            target.write_text(text, encoding="utf-8")
    if stale:
        sys.exit(f"Out of date: {', '.join(stale)}. Run python3 build.py")
    print(f"{len(lessons)} lessons OK")


if __name__ == "__main__":
    main()
