#!/usr/bin/env bash
# The gate of this repository. Run it from anywhere: bash scripts/check.sh
#
# 1. The manifest: valid JSON, unique plugin names, every source a GitHub repository.
# 2. The README: one table row per plugin, and every stated count equals the manifest.
# 3. Every listed repository: public, and its plugin.json has the entry's name.
#    This step needs the network. It reads raw.githubusercontent.com with no
#    credentials, so a private or missing repository fails.
# 4. claude plugin validate, when the claude CLI is on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

python3 - <<'PY'
import json, re, sys, urllib.request, urllib.error

fail = []
m = json.load(open(".claude-plugin/marketplace.json"))
plugins = m["plugins"]
names = [p["name"] for p in plugins]
repos = {}

for dup in sorted({n for n in names if names.count(n) > 1}):
    fail.append(f"manifest: plugin name listed twice: {dup}")
for p in plugins:
    src = p.get("source")
    if not (isinstance(src, dict) and src.get("source") == "github"
            and re.fullmatch(r"[\w.-]+/[\w.-]+", src.get("repo", ""))):
        fail.append(f"manifest: {p['name']}: source is not a github owner/repo")
        continue
    repos[p["name"]] = src["repo"]
    if not p.get("description"):
        fail.append(f"manifest: {p['name']}: no description")
print(f"manifest: {len(plugins)} plugins, {len(set(names))} unique names")

readme = open("README.md").read()
rows = re.findall(r"^\| `([^`]+)` \| (.+) \| \[([^\]]+)\]\(https://github\.com/([^)]+)\) \|$", readme, re.M)
by_name = {p["name"]: p for p in plugins}
for name, desc, label, repo in rows:
    p = by_name.get(name)
    if p is None:
        fail.append(f"README: row for a plugin the manifest does not list: {name}")
    elif (desc, label, repo) != (p["description"], repos.get(name), repos.get(name)):
        fail.append(f"README: row differs from the manifest: {name}")
for name in names:
    if [r[0] for r in rows].count(name) != 1:
        fail.append(f"README: expected one row for {name}")
counts = re.findall(r"\b(\d+) plugins\b", readme + " " + m.get("description", ""))
for c in counts:
    if int(c) != len(plugins):
        fail.append(f"count: text says {c} plugins, the manifest has {len(plugins)}")
print(f"README: {len(rows)} table rows, {len(counts)} stated counts")

public = 0
for name, repo in repos.items():
    url = f"https://raw.githubusercontent.com/{repo}/HEAD/.claude-plugin/plugin.json"
    try:
        with urllib.request.urlopen(url, timeout=30) as r:
            manifest_name = json.load(r).get("name")
    except urllib.error.HTTPError as e:
        fail.append(f"repo: {repo}: not public, or no plugin.json (HTTP {e.code})")
        continue
    except (urllib.error.URLError, OSError, ValueError) as e:
        fail.append(f"repo: {repo}: could not read plugin.json ({e})")
        continue
    public += 1
    if manifest_name != name:
        fail.append(f"repo: {repo}: plugin.json name is {manifest_name}, the entry says {name}")
print(f"repos: {public} of {len(repos)} public with a plugin.json")

for line in fail:
    print("FAIL " + line)
sys.exit(1 if fail else 0)
PY

if command -v claude >/dev/null 2>&1; then
  claude plugin validate .
else
  echo "claude CLI not found: skipped claude plugin validate"
fi
echo "check: ok"
