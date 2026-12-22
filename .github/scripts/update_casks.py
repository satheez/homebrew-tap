#!/usr/bin/env python3
"""Points every cask at its app's latest published GitHub release.

For each Casks/*.rb whose url downloads from a GitHub release, this reads the
app's latest release (drafts and pre-releases are skipped), and when it is newer
than the cask's version, downloads that release's zip, checks it against the
release's SHA256SUMS.txt when there is one, and writes the new version and
checksum into the cask. It never moves a cask to an older version.

Prints one line per cask and exits 0 even when nothing changed.
"""

import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path

CASKS = Path(__file__).resolve().parents[2] / "Casks"
URL_PATTERN = re.compile(
    r'url "https://github\.com/(?P<owner>[\w.-]+)/(?P<repo>[\w.-]+)/releases/download/'
    r'v#\{version\}/(?P<asset>[^"]+)"'
)
VERSION_PATTERN = re.compile(r'^(\s*version ")([^"]+)(")', re.MULTILINE)
SHA_PATTERN = re.compile(r'^(\s*sha256 ")([0-9a-f]{64})(")', re.MULTILINE)


def request(url: str, accept: str = "application/vnd.github+json") -> urllib.request.Request:
    headers = {"Accept": accept, "User-Agent": "satheez-homebrew-tap"}
    token = os.environ.get("GITHUB_TOKEN")
    if token and url.startswith("https://api.github.com/"):
        headers["Authorization"] = f"Bearer {token}"
    return urllib.request.Request(url, headers=headers)


def latest_release(owner: str, repo: str) -> dict | None:
    try:
        with urllib.request.urlopen(request(f"https://api.github.com/repos/{owner}/{repo}/releases/latest")) as r:
            return json.load(r)
    except urllib.error.HTTPError as error:
        if error.code == 404:  # no published release yet
            return None
        raise


def download(url: str) -> bytes:
    with urllib.request.urlopen(request(url, accept="application/octet-stream")) as r:
        return r.read()


def version_key(version: str) -> tuple:
    return tuple(int(part) if part.isdigit() else part for part in re.split(r"[.-]", version))


def update(cask: Path) -> str:
    text = cask.read_text()
    url = URL_PATTERN.search(text)
    version = VERSION_PATTERN.search(text)
    sha = SHA_PATTERN.search(text)
    if not (url and version and sha):
        return f"{cask.stem}: skipped, not a single-download GitHub release cask"

    current = version.group(2)
    release = latest_release(url["owner"], url["repo"])
    if release is None:
        return f"{cask.stem}: no published release"
    latest = release["tag_name"].removeprefix("v")
    if version_key(latest) <= version_key(current):
        return f"{cask.stem}: up to date at {current}"

    asset_name = url["asset"].replace("#{version}", latest)
    assets = {asset["name"]: asset["browser_download_url"] for asset in release.get("assets", [])}
    if asset_name not in assets:
        return f"{cask.stem}: {latest} has no {asset_name}, left at {current}"

    digest = hashlib.sha256(download(assets[asset_name])).hexdigest()
    if "SHA256SUMS.txt" in assets:
        sums = download(assets["SHA256SUMS.txt"]).decode()
        listed = {line.split()[-1].lstrip("*"): line.split()[0] for line in sums.splitlines() if line.strip()}
        if listed.get(asset_name) not in (None, digest):
            return f"{cask.stem}: {latest} checksum doesn't match SHA256SUMS.txt, left at {current}"

    text = VERSION_PATTERN.sub(rf"\g<1>{latest}\g<3>", text, count=1)
    text = SHA_PATTERN.sub(rf"\g<1>{digest}\g<3>", text, count=1)
    cask.write_text(text)
    return f"{cask.stem}: {current} -> {latest}"


def main() -> int:
    failed = False
    for cask in sorted(CASKS.glob("*.rb")):
        try:
            print(update(cask))
        except Exception as error:  # one app's problem shouldn't stop the rest
            failed = True
            print(f"{cask.stem}: failed, {error}", file=sys.stderr)
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
