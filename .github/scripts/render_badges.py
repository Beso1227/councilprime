#!/usr/bin/env python3
"""Render Project Counsel's dynamic badges as dark, rounded SVG pills.

Matches the static badge design in .github/badges/ (dark gradient background,
gradient border, neon dot, uppercase monospace label, gradient value).
The GitHub Actions "Badges" workflow runs this script and publishes the SVGs
to the orphan `badges` branch, which the README references.

Usage:
  python .github/scripts/render_badges.py --out dist-badges
  python .github/scripts/render_badges.py --self-test
"""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
import tempfile
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
from datetime import datetime, timezone
from pathlib import Path
from xml.sax.saxutils import escape

# ---------------------------------------------------------------------------
# Palettes (edge gradient start/end, dot, value gradient start/end)
# ---------------------------------------------------------------------------
PALETTES = {
    "green":       {"edge": ("#34d399", "#22d3ee"), "dot": "#34d399", "val": ("#6ee7b7", "#67e8f9")},
    "red":         {"edge": ("#f87171", "#fb7185"), "dot": "#f87171", "val": ("#fca5a5", "#fda4af")},
    "amber":       {"edge": ("#fbbf24", "#f59e0b"), "dot": "#fbbf24", "val": ("#fde68a", "#fcd34d")},
    "slate":       {"edge": ("#94a3b8", "#64748b"), "dot": "#94a3b8", "val": ("#cbd5e1", "#94a3b8")},
    "cyan":        {"edge": ("#22d3ee", "#38bdf8"), "dot": "#22d3ee", "val": ("#67e8f9", "#7dd3fc")},
    "cyan_violet": {"edge": ("#22d3ee", "#a78bfa"), "dot": "#22d3ee", "val": ("#67e8f9", "#c4b5fd")},
    "cyan_indigo": {"edge": ("#22d3ee", "#818cf8"), "dot": "#22d3ee", "val": ("#67e8f9", "#a5b4fc")},
    "violet":      {"edge": ("#a78bfa", "#818cf8"), "dot": "#a78bfa", "val": ("#c4b5fd", "#a5b4fc")},
    "fuchsia":     {"edge": ("#a78bfa", "#e879f9"), "dot": "#a78bfa", "val": ("#c4b5fd", "#f0abfc")},
    "emerald":     {"edge": ("#34d399", "#2dd4bf"), "dot": "#34d399", "val": ("#6ee7b7", "#5eead4")},
    "pink":        {"edge": ("#f472b6", "#a78bfa"), "dot": "#f472b6", "val": ("#f9a8d4", "#c4b5fd")},
}

MONO = "ui-monospace, SFMono-Regular, Menlo, Consolas, monospace"


def badge_svg(label: str, value: str, palette: str) -> str:
    """Return a standalone SVG string for one badge."""
    pal = PALETTES[palette]
    edge_a, edge_b = pal["edge"]
    val_a, val_b = pal["val"]
    dot = pal["dot"]

    label = label.upper()
    value = value.upper()
    # Geometry tuned against the static badges in .github/badges/.
    divider = round(36 + len(label) * 8.6 + 14)
    value_x = divider + 12
    value_w = len(value) * 9.9
    width = round(value_x + value_w + 16)
    highlight_w = width - 20
    aria = escape(f"{label}: {value}", {'"': "&quot;"})
    label_xml = escape(label)
    value_xml = escape(value)

    return f"""<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="44" viewBox="0 0 {width} 44" role="img" aria-label="{aria}">
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#0b1220"/>
      <stop offset="1" stop-color="#111827"/>
    </linearGradient>
    <linearGradient id="edge" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="{edge_a}"/>
      <stop offset="1" stop-color="{edge_b}"/>
    </linearGradient>
    <linearGradient id="val" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="{val_a}"/>
      <stop offset="1" stop-color="{val_b}"/>
    </linearGradient>
  </defs>
  <rect x="1" y="1" width="{width - 2}" height="42" rx="13" fill="url(#bg)" stroke="url(#edge)" stroke-width="1.5"/>
  <rect x="10" y="3" width="{highlight_w}" height="1" rx="0.5" fill="#ffffff" opacity="0.08"/>
  <circle cx="23" cy="22" r="4" fill="{dot}"/>
  <text x="36" y="26" font-family="{MONO}" font-size="12" letter-spacing="1.2" fill="#94a3b8">{label_xml}</text>
  <line x1="{divider}" y1="12" x2="{divider}" y2="32" stroke="#334155" stroke-width="1"/>
  <text x="{value_x}" y="27" font-family="{MONO}" font-size="14" font-weight="700" letter-spacing="1" fill="url(#val)">{value_xml}</text>
</svg>
"""


class GitHub:
    def __init__(self, repo: str, token: str = "", api: str = "https://api.github.com"):
        self.repo = repo
        self.token = token
        self.api = api.rstrip("/")

    def request(self, path: str):
        url = path if path.startswith("http") else f"{self.api}{path}"
        req = urllib.request.Request(url, method="GET")
        req.add_header("Accept", "application/vnd.github+json")
        req.add_header("User-Agent", "project-counsel-badges")
        req.add_header("X-GitHub-Api-Version", "2022-11-28")
        if self.token:
            req.add_header("Authorization", f"Bearer {self.token}")
        with urllib.request.urlopen(req, timeout=30) as resp:
            body = resp.read()
            link = resp.headers.get("Link", "") or ""
            data = json.loads(body.decode("utf-8")) if body else None
            return data, link


def workflow_state(gh: GitHub, name: str, branch: str = "main") -> tuple[str, str]:
    """Return (value, state) for the latest run of a named workflow on branch."""
    try:
        workflows, _ = gh.request("/repos/{}/actions/workflows?per_page=100".format(gh.repo))
        target = None
        for wf in (workflows or {}).get("workflows", []):
            if (wf.get("name") or "").lower() == name.lower():
                target = wf
                break
        if not target:
            return "NO RUNS", "slate"
        runs, _ = gh.request(
            f"/repos/{gh.repo}/actions/workflows/{target['id']}/runs"
            f"?branch={urllib.parse.quote(branch)}&per_page=1"
        )
        items = (runs or {}).get("workflow_runs", [])
        if not items:
            return "NO RUNS", "slate"
        run = items[0]
        status = (run.get("status") or "").lower()
        conclusion = (run.get("conclusion") or "").lower()
        if status == "completed":
            if conclusion == "success":
                return "PASSING", "pass"
            if conclusion in ("failure", "timed_out", "startup_failure", "action_required"):
                return "FAILING", "red"
            return (conclusion or "IDLE").upper(), "slate"
        return (status or "queued").upper(), "amber"
    except Exception as exc:  # noqa: BLE001 - keep rendering other badges
        print(f"warning: workflow {name} status failed: {exc}", file=sys.stderr)
        return "UNKNOWN", "slate"


def _get(gh: GitHub, path: str, default=None):
    try:
        data, _ = gh.request(path)
        return data if data is not None else default
    except Exception as exc:  # noqa: BLE001
        print(f"warning: GET {path} failed: {exc}", file=sys.stderr)
        return default


def format_commit_date(dt: datetime, now: datetime) -> str:
    if dt.date() == now.date():
        return "TODAY"
    if dt.year == now.year:
        return f"{dt.strftime('%b').upper()} {dt.day}"
    return f"{dt.strftime('%b').upper()} {dt.day}, {dt.year}"


def collect(gh: GitHub, now: datetime) -> dict[str, tuple[str, str, str]]:
    """Fetch live data and return {filename: (label, value, palette)}."""
    repo_data = _get(gh, f"/repos/{gh.repo}", {}) or {}
    stars = repo_data.get("stargazers_count")
    forks = repo_data.get("forks_count")
    stars_txt = str(stars) if isinstance(stars, int) else "?"
    forks_txt = str(forks) if isinstance(forks, int) else "?"

    # Open issues (exclude pull requests via the search API).
    issues_txt = "?"
    search = _get(
        gh,
        "/search/issues?q="
        + urllib.parse.quote(f"repo:{gh.repo} type:issue state:open")
        + "&per_page=1",
        {},
    ) or {}
    if isinstance(search.get("total_count"), int):
        issues_txt = f"{search['total_count']} OPEN"
    else:
        issues = _get(gh, f"/repos/{gh.repo}/issues?state=open&per_page=100", []) or []
        count = sum(1 for item in issues if "pull_request" not in item)
        issues_txt = f"{count} OPEN"

    # Contributors (anon=true includes email-only contributors; Link last page = count).
    contributors_txt = "?"
    try:
        data, link = gh.request(f"/repos/{gh.repo}/contributors?per_page=1&anon=1")
        last = re.search(r'[?&]page=(\d+)>;\s*rel="last"', link or "")
        if last:
            contributors_txt = last.group(1)
        elif isinstance(data, list):
            contributors_txt = str(len(data))
    except Exception as exc:  # noqa: BLE001
        print(f"warning: contributors failed: {exc}", file=sys.stderr)

    # Latest release tag.
    release_txt = "NONE"
    rel = _get(gh, f"/repos/{gh.repo}/releases/latest", None)
    if isinstance(rel, dict) and rel.get("tag_name"):
        release_txt = str(rel["tag_name"])
    else:
        rels = _get(gh, f"/repos/{gh.repo}/releases?per_page=1", []) or []
        if rels and isinstance(rels[0], dict) and rels[0].get("tag_name"):
            release_txt = str(rels[0]["tag_name"])

    # Last commit date on main.
    commit_txt = "?"
    commits = _get(gh, f"/repos/{gh.repo}/commits?sha=main&per_page=1", []) or []
    if commits:
        commit = commits[0].get("commit", {}) or {}
        stamp = (commit.get("committer") or {}).get("date") or (commit.get("author") or {}).get("date")
        if stamp:
            try:
                dt = datetime.fromisoformat(stamp.replace("Z", "+00:00")).astimezone(timezone.utc)
                commit_txt = format_commit_date(dt, now)
            except ValueError:
                commit_txt = "?"

    ci_val, ci_state = workflow_state(gh, "CI")
    cq_val, cq_state = workflow_state(gh, "CodeQL")

    def pass_palette(state: str, passing: str) -> str:
        if state == "pass":
            return passing
        if state in ("red", "amber", "slate"):
            return state
        return "slate"

    return {
        "ci.svg": ("CI", ci_val, pass_palette(ci_state, "green")),
        "codeql.svg": ("CODEQL", cq_val, pass_palette(cq_state, "cyan_violet")),
        "release.svg": ("RELEASE", release_txt, "fuchsia"),
        "stars.svg": ("STARS", stars_txt, "cyan"),
        "forks.svg": ("FORKS", forks_txt, "violet"),
        "issues.svg": ("ISSUES", issues_txt, "emerald"),
        "commit.svg": ("LAST COMMIT", commit_txt, "cyan_indigo"),
        "contributors.svg": ("CONTRIBUTORS", contributors_txt, "pink"),
    }


def write_badges(out_dir: Path, badges: dict[str, tuple[str, str, str]]) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, (label, value, palette) in badges.items():
        svg = badge_svg(label, value, palette)
        ET.fromstring(svg)  # fail loudly on malformed output
        (out_dir / name).write_text(svg, encoding="utf-8", newline="\n")


def self_test() -> int:
    """Offline render test covering every palette and workflow state."""
    samples = {
        "ci-pass.svg": ("CI", "PASSING", "green"),
        "ci-fail.svg": ("CI", "FAILING", "red"),
        "ci-run.svg": ("CI", "RUNNING", "amber"),
        "ci-idle.svg": ("CI", "NO RUNS", "slate"),
        "codeql.svg": ("CODEQL", "PASSING", "cyan_violet"),
        "release.svg": ("RELEASE", "v3.0.0", "fuchsia"),
        "stars.svg": ("STARS", "0", "cyan"),
        "forks.svg": ("FORKS", "0", "violet"),
        "issues.svg": ("ISSUES", "0 OPEN", "emerald"),
        "commit.svg": ("LAST COMMIT", "TODAY", "cyan_indigo"),
        "contributors.svg": ("CONTRIBUTORS", "2", "pink"),
    }
    # Cover every remaining palette too.
    for i, name in enumerate(sorted(PALETTES)):
        samples[f"palette-{i}.svg"] = ("TEST", name.upper(), name)
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp)
        write_badges(out, samples)
        for path in sorted(out.glob("*.svg")):
            root = ET.parse(path).getroot()
            width = int(root.attrib["width"])
            height = int(root.attrib["height"])
            if height != 44 or width < 120:
                print(f"self-test failed: {path.name} has bad size {width}x{height}", file=sys.stderr)
                return 1
            text = path.read_text(encoding="utf-8")
            if "None" in text or "nan" in text.lower():
                print(f"self-test failed: {path.name} contains placeholder text", file=sys.stderr)
                return 1
    print(f"self-test ok ({len(samples)} badges)")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Render dynamic Project Counsel badges")
    parser.add_argument("--repo", default="Beso1227/project-counsel")
    parser.add_argument("--out", default="dist-badges")
    parser.add_argument("--token", default=os.environ.get("GITHUB_TOKEN", ""))
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--date", default="", help="override UTC now (ISO 8601) for testing")
    args = parser.parse_args()

    if args.self_test:
        return self_test()

    now = (
        datetime.fromisoformat(args.date.replace("Z", "+00:00")).astimezone(timezone.utc)
        if args.date
        else datetime.now(timezone.utc)
    )
    gh = GitHub(args.repo, args.token)
    badges = collect(gh, now)
    write_badges(Path(args.out), badges)
    print(f"rendered {len(badges)} badges to {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
