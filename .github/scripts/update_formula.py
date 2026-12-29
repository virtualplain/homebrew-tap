#!/usr/bin/env python3
"""Update one Homebrew formula from a published GitHub release."""
import argparse
import json
import re
import subprocess
import urllib.request
from pathlib import Path

RUST_TARGETS = ("aarch64-apple-darwin", "x86_64-unknown-linux-gnu")
# The repository with the releases, the name at the start of each archive, and the targets.
PROJECTS = {
    "forgetmenot": ("forgetmenot", "fmn", RUST_TARGETS),
    "pplz": ("pplz", "pplz", RUST_TARGETS),
    "straddle": ("straddle-releases", "straddle", ("macos-arm64",)),
}
# A formula with its own download address. The others download from GitHub.
DOWNLOADS = {"straddle": "https://virtualplain.cc/straddle/download"}
# A formula whose newest version is in a file on the website. The others follow the latest GitHub release.
LATEST = {"straddle": "https://virtualplain.cc/straddle/releases/stable.txt"}
FORMULAE = Path(__file__).resolve().parents[2] / "Formula"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"


def replace_once(text, pattern, value):
    updated, count = re.subn(pattern, rf"\g<1>{value}", text, flags=re.M)
    if count != 1:
        raise ValueError(f"Expected one formula match for {pattern}, found {count}")
    return updated


def latest(name):
    """Return the version from the website, or None for a formula that follows GitHub."""
    if name not in LATEST:
        return None
    request = urllib.request.Request(LATEST[name], headers={"User-Agent": "homebrew-tap"})
    with urllib.request.urlopen(request, timeout=30) as response:
        tag = response.read(1024).decode().strip()
    if not re.fullmatch(f"v{VERSION}", tag):
        raise ValueError(f"Expected a stable version in {LATEST[name]}, got {tag!r}")
    return tag[1:]


def update(name, requested):
    if requested and not re.fullmatch(VERSION, requested):
        raise ValueError("Expected a version such as 0.1.0")
    requested = requested or latest(name)
    endpoint = f"tags/v{requested}" if requested else "latest"
    repository, binary, targets = PROJECTS[name]
    repo = f"virtualplain/{repository}"
    release = json.loads(subprocess.check_output(["gh", "api", f"repos/{repo}/releases/{endpoint}"]))
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(f"v{VERSION}", tag):
        raise ValueError(f"Expected a stable release, got {tag!r}")
    version = tag[1:]
    if requested and version != requested:
        raise ValueError(f"Expected v{requested}, got {tag}")

    downloads = DOWNLOADS.get(name, f"https://github.com/{repo}/releases/download")
    assets = {a["name"]: a.get("digest") for a in release["assets"]}
    path = FORMULAE / f"{name}.rb"
    text = replace_once(path.read_text(), r'^(  version ")[^"]+(?="$)', version)
    for target in targets:
        filename = f"{binary}-{tag}-{target}.tar.gz"
        digest = assets.get(filename)
        if not digest or not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
            raise ValueError(f"Missing or invalid SHA-256 for {filename}")
        url = f"{downloads}/{tag}/{filename}"
        template = url.replace(tag, "v#{version}")
        pattern = rf'^(    url "{re.escape(template)}"\n    sha256 ")[^"]+(?="$)'
        text = replace_once(text, pattern, digest.removeprefix("sha256:"))

    path.write_text(text)
    return version


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("formula", choices=PROJECTS)
    parser.add_argument("version", nargs="?", default="")
    args = parser.parse_args()
    print(update(args.formula, args.version))
