# Adapter: GitHub Copilot

Canonical methodology: `SKILL.md` (do not duplicate here).

## Mechanism
Use the currently documented Copilot custom-instructions / agent / skill
mechanism for the target surface (editor, CLI, coding agent). Implicit skill
invocation support varies by surface; where unsupported, install a minimal
routing instruction and label activation honestly. Never claim automatic
activation without a test.

## Installation
Project-local instructions via `install/`; preserve existing `.github/` and
editor config; never overwrite unrelated files.

## Companions
Companion support **unverified**; see `integrations/`.

## Verification status
Automatic invocation: **unverified**. Record in `docs/compatibility-matrix.md`.
