#!/usr/bin/env node
'use strict';

// Thin cross-platform wrapper. The shell and PowerShell installers in
// install/ remain the single source of truth for installation behavior.

const { spawnSync } = require('child_process');
const path = require('path');

const ROOT = path.resolve(__dirname, '..');
const VERSION = require(path.join(ROOT, 'package.json')).version;

const HELP = `Project Counsel v${VERSION}

Install the Project Counsel skill into a supported coding agent.

Usage:
  npx project-counsel [options]
  npx project-counsel@latest [options]   (force newest published version)

Options (all optional; missing values are asked interactively):
  --local              Install into the current project only
  --global             Install into the global user location
  --agent NAME         opencode | codex | claude-code | cursor | windsurf |
                       gemini-cli | github-copilot | cline | roo-code
  --all                Install into all detected supported agents
  --project PATH       Project directory for local installs (default: cwd)
  --companions LIST    plannotator | cloudflare | both | none | existing
  --yes                Non-interactive: accept detected defaults
  --update             Back up, then reinstall (keeps the last 3 backups)
  --status             Show installed versions/paths and latest published
  --check-update       Compare installed vs latest (exit 10 if update available)
  --rollback           Restore the most recent backup for selected agent(s)
  --offline            With --status: skip the npm registry version check
  --uninstall          Remove Project Counsel-owned installation files
  --help               Show this help
  --version            Show the CLI package version

Examples:
  npx project-counsel --local --agent opencode --companions none --yes
  npx project-counsel --global --all --companions both --yes
  npx project-counsel --status
  npx project-counsel --check-update
  npx project-counsel@latest --update --yes
  npx project-counsel --rollback --global --agent opencode --yes

Companions are optional and use their own official integrations; this
installer never downloads or executes companion code silently.
`;

const argv = process.argv.slice(2);
if (argv.length === 0 || argv.includes('--help') || argv.includes('-h')) {
  process.stdout.write(HELP);
  process.exit(0);
}
if (argv.includes('--version') || argv.includes('-v')) {
  process.stdout.write(`${VERSION}\n`);
  process.exit(0);
}

const FLAG_MAP = {
  '--local': '-Local',
  '--global': '-Global',
  '--agent': '-Agent',
  '--all': '-All',
  '--project': '-Project',
  '--companions': '-Companions',
  '--yes': '-Yes',
  '--update': '-Update',
  '--status': '-Status',
  '--check-update': '-CheckUpdate',
  '--rollback': '-Rollback',
  '--offline': '-Offline',
  '--uninstall': '-Uninstall'
};
const VALUE_FLAGS = new Set(['--agent', '--project', '--companions']);

function toPowerShellArgs(args) {
  const out = [];
  for (let i = 0; i < args.length; i += 1) {
    const a = args[i];
    if (a === '--help' || a === '-h') {
      out.push('-Help');
    } else if (Object.prototype.hasOwnProperty.call(FLAG_MAP, a)) {
      out.push(FLAG_MAP[a]);
      if (VALUE_FLAGS.has(a) && i + 1 < args.length) {
        out.push(args[i + 1]);
        i += 1;
      }
    } else {
      out.push(a);
    }
  }
  return out;
}

const isWindows = process.platform === 'win32';
const command = isWindows ? 'powershell.exe' : 'bash';
const script = path.join(ROOT, 'install', isWindows ? 'install.ps1' : 'install.sh');
const args = isWindows
  ? ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', script, ...toPowerShellArgs(argv)]
  : [script, ...argv];

const result = spawnSync(command, args, { stdio: 'inherit', cwd: process.cwd() });
if (result.error) {
  process.stderr.write(`[PC] Could not run the installer: ${result.error.message}\n`);
  process.exit(1);
}
process.exit(result.status == null ? 1 : result.status);
