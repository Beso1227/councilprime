# Contributing

## Development

Requirements: Node.js 18+, Python 3.10+ (for `tests/verify.py`), and bash and/or
PowerShell for installer changes.

- Run `python tests/verify.py` before every commit.
- Run `npm pack --dry-run` to inspect the published file list.
- Installer changes must be smoke-tested on bash and PowerShell: install,
  `--status --offline`, `--update`, `--rollback`, and `--uninstall`.
- Keep LF line endings for shell scripts and repository text files; `.ps1`
  files use CRLF (enforced by `.gitattributes`).

## Release checklist

1. Bump `VERSION`, `package.json`, and the top `CHANGELOG.md` heading.
2. Run `python tests/verify.py` and `npm pack --dry-run`.
3. Commit, tag `vX.Y.Z`, and push `main` plus the tag.
4. Create a GitHub Release from the tag with the matching CHANGELOG notes.
5. Publish with `npm publish` (requires `npm login`).
6. Users update with `npx project-counsel@latest --update ...`.

## License and contributions

Project Counsel is dual-licensed under **AGPL-3.0-only** and a paid commercial
license — see [LICENSING.md](LICENSING.md).

Before we can merge an outside contribution, you must agree to the
[Individual CLA](legal/ICLA.md) (and, if you contribute on behalf of an
organization, have it sign the [Corporate CLA](legal/CCLA.md)). The CLA keeps
your copyright while granting the maintainer the rights needed to distribute
your contribution under both AGPL-3.0-only and the commercial license. State
your agreement in the pull request (for example, "I agree to the Project
Counsel ICLA") and provide your GitHub username. Do not contribute code you
cannot license this way.

## Evidence and honesty

- Never fabricate findings, versions, tests, rankings, or host compatibility.
- Record host activation results in `docs/compatibility-matrix.md` only after
  real tests.
- Keep companions independent; never silently install or auto-update them.
- Do not commit secrets, tokens, or private source code.

## Commit identity

Commits in this repository should be authored and committed by the owner's
GitHub account (`Basem Hany <134738533+Beso1227@users.noreply.github.com>`).
