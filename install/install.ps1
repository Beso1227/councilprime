# Project Counsel - universal installer (Windows PowerShell)
# Safe by default: previews paths, backs up existing installs, never touches
# unrelated config. Companion installation is user-controlled and prints each
# companion's official documented integration (no silent downloads).
param(
  [switch]$Local, [switch]$Global, [string]$Agent, [switch]$All,
  [string]$Project = (Get-Location).Path,
  [string]$Companions, [switch]$Yes, [switch]$Update, [switch]$Uninstall,
  [switch]$Help
)

$Version = "1.0.0"
$Src = Split-Path -Parent $PSScriptRoot
function Log($m){ Write-Host "[PC] $m" }
function Warn($m){ Write-Warning "[PC] $m" }
function Fail($m){ Write-Error "[PC] $m"; exit 1 }
function Hr(){ Write-Host ('-' * 46) }

if ($Help) {
@"
Project Counsel installer v$Version

Usage: install.ps1 [options]
  -Local               Install into the current project only
  -Global              Install into the global user location
  -Agent NAME          Target one agent (see supported list below)
  -All                 Target all detected supported agents
  -Project PATH        Project directory for local installs (default: cwd)
  -Companions LIST     plannotator | cloudflare | both | none
  -Yes                 Non-interactive: accept detected defaults
  -Update              Back up then reinstall (safe update)
  -Uninstall           Delegate to uninstall.ps1
  -Help                Show this help

Supported agents:
  opencode codex claude-code cursor windsurf gemini-cli
  github-copilot cline roo-code

Destinations follow documented conventions and are shown for review before
writing. Companions print official instructions; nothing is downloaded silently.
"@
  exit 0
}

if ($Uninstall) {
  $u = Join-Path $PSScriptRoot 'uninstall.ps1'
  & $u -Agent $Agent -Project $Project -Yes:$Yes -Global:$Global -Local:$Local
  exit $LASTEXITCODE
}

$agents = @(
  @{ id='opencode';       name='OpenCode';       global=Join-Path $env:USERPROFILE '.config\opencode\skills' },
  @{ id='codex';          name='OpenAI Codex';   global=Join-Path $env:USERPROFILE '.codex\skills' },
  @{ id='claude-code';    name='Claude Code';    global=Join-Path $env:USERPROFILE '.claude\skills' },
  @{ id='cursor';         name='Cursor';         global=Join-Path $env:USERPROFILE '.cursor\rules' },
  @{ id='windsurf';       name='Windsurf';       global=Join-Path $env:USERPROFILE '.windsurf\rules' },
  @{ id='gemini-cli';     name='Gemini CLI';     global=Join-Path $env:USERPROFILE '.gemini\skills' },
  @{ id='github-copilot'; name='GitHub Copilot'; global=Join-Path $env:USERPROFILE '.config\github-copilot\skills' },
  @{ id='cline';          name='Cline';          global=Join-Path $env:USERPROFILE '.cline\rules' },
  @{ id='roo-code';       name='Roo Code';       global=Join-Path $env:USERPROFILE '.roo\rules' }
)

function DisplayFor($id){
  foreach($a in $agents){ if($a.id -eq $id){ return $a.name } }
  return $id
}
function GlobalFor($id){
  foreach($a in $agents){ if($a.id -eq $id){ return $a.global } }
  return (Join-Path $env:USERPROFILE ('skills\' + $id))
}
function DestFor($id, $scope, $project){
  if($scope -eq 'global'){ return Join-Path (GlobalFor $id) 'project-counsel' }
  if($id -eq 'opencode')       { return Join-Path $project '.opencode\skills\project-counsel' }
  if($id -eq 'codex')          { return Join-Path $project '.codex\skills\project-counsel' }
  if($id -eq 'claude-code')    { return Join-Path $project '.claude\skills\project-counsel' }
  if($id -eq 'cursor')         { return Join-Path $project '.cursor\rules\project-counsel' }
  if($id -eq 'windsurf')       { return Join-Path $project '.windsurf\rules\project-counsel' }
  if($id -eq 'gemini-cli')     { return Join-Path $project '.gemini\skills\project-counsel' }
  if($id -eq 'github-copilot') { return Join-Path $project '.github\skills\project-counsel' }
  if($id -eq 'cline')          { return Join-Path $project '.cline\rules\project-counsel' }
  if($id -eq 'roo-code')       { return Join-Path $project '.roo\rules\project-counsel' }
  return Join-Path $project 'project-counsel'
}
function DetectAgents{
  $found = @()
  foreach($a in $agents){
    $cmd = $null
    if($a.id -eq 'opencode')       { $cmd = 'opencode' }
    elseif($a.id -eq 'codex')      { $cmd = 'codex' }
    elseif($a.id -eq 'claude-code'){ $cmd = 'claude' }
    elseif($a.id -eq 'cursor')     { $cmd = 'cursor' }
    elseif($a.id -eq 'gemini-cli') { $cmd = 'gemini' }
    elseif($a.id -eq 'github-copilot'){ $cmd = 'copilot' }
    if($cmd -and (Get-Command $cmd -ErrorAction SilentlyContinue)){ $found += $a.id }
    elseif(-not $cmd -and (Test-Path $a.global)){ $found += $a.id }
  }
  return $found
}

Hr; Log "PROJECT COUNSEL - UNIVERSAL INSTALLER v$Version"; Hr

$scope = ''
if($Global){ $scope = 'global' } elseif($Local){ $scope = 'local' }
$targets = @()
if($All){
  $targets = @(DetectAgents)
} elseif($Agent){
  $known = $false
  foreach($a in $agents){ if($a.id -eq $Agent){ $known = $true } }
  if(-not $known){ Fail "Unsupported agent: $Agent" }
  $targets = @($Agent)
} elseif($Yes){
  $targets = @(DetectAgents)
  if($targets.Count -eq 0){ Fail "No agents detected; use -Agent NAME" }
} else {
  Write-Host "STEP 1 - SELECT CODING AGENT"
  Write-Host " [1] Detect installed agents   [2] Select manually   [3] All detected"
  $c = Read-Host "Choice"
  if($c -eq '1' -or $c -eq '3'){ $targets = @(DetectAgents) }
  elseif($c -eq '2'){
    $raw = Read-Host "Agent id(s), space separated"
    $targets = $raw -split '\s+' | Where-Object { $_ }
  } else { Fail "Invalid choice" }
  Write-Host "STEP 2 - INSTALLATION SCOPE"
  $c = Read-Host " [1] Project-Local  [2] Global"
  if($c -eq '2'){ $scope = 'global' } else { $scope = 'local' }
  Write-Host "STEP 3 - COMPANIONS"
  Write-Host " [1] Plannotator  [2] Cloudflare Security Audit  [3] Both  [4] Skip"
  $c = Read-Host "Choice"
  if($c -eq '1'){ $Companions = 'plannotator' }
  elseif($c -eq '2'){ $Companions = 'cloudflare' }
  elseif($c -eq '3'){ $Companions = 'both' }
  else { $Companions = 'none' }
}
if(-not $scope){ $scope = 'local' }
if($targets.Count -eq 0){ Fail "No agents selected" }
if(-not $Companions){ $Companions = 'none' }

Hr; Log "STEP 5 - INSTALLATION REVIEW"
Log "Source:      $Src"; Log "Scope:       $scope"; Log "Companions:  $Companions"
Log "Auto-invoke: strongest documented mechanism (see adapters/)"; Log "Targets:"
foreach($id in $targets){
  $known = $false
  foreach($a in $agents){ if($a.id -eq $id){ $known = $true } }
  if(-not $known){ Warn "Skipping unsupported agent: $id"; continue }
  Log "  - $(DisplayFor $id) -> $(DestFor $id $scope $Project)"
}
Hr
if(-not $Yes){
  $ans = Read-Host "Confirm installation? [y/N]"
  if($ans -ne 'y' -and $ans -ne 'Y' -and $ans -ne 'yes' -and $ans -ne 'YES'){ Log "Cancelled."; exit 0 }
}

foreach($id in $targets){
  $known = $false
  foreach($a in $agents){ if($a.id -eq $id){ $known = $true } }
  if(-not $known){ continue }
  $dest = DestFor $id $scope $Project
  Log "Installing Project Counsel for $(DisplayFor $id) -> $dest"
  if($Update -and (Test-Path $dest)){
    $bak = "$dest.pc-bak." + (Get-Date -Format yyyyMMddHHmmss)
    Move-Item $dest $bak; Log "  Backup: $bak"
  }
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  Copy-Item (Join-Path $Src 'SKILL.md') (Join-Path $dest 'SKILL.md') -Force
  foreach($d in @('references','adapters','integrations','assets')){
    Copy-Item (Join-Path $Src $d) (Join-Path $dest $d) -Recurse -Force
  }
  if($id -eq 'codex'){
    $codexBase = Split-Path -Parent (Split-Path -Parent $dest)
    $adir = Join-Path $codexBase 'agents'
    $yaml = Join-Path $adir 'openai.yaml'
    $marker = Join-Path $adir '.pc-managed-openai-yaml'
    if(Test-Path $yaml){
      Warn "Existing agents\openai.yaml preserved; implicit invocation needs manual config."
    } else {
      New-Item -ItemType Directory -Force -Path $adir | Out-Null
      Copy-Item (Join-Path $Src 'config\agents\openai.yaml') $yaml -Force
      Set-Content -Path $marker -Value 'project-counsel' -Encoding ascii
      Log "  Implicit invocation enabled via agents\openai.yaml"
    }
  }
  Log "  Done."
}

if($Companions -ne 'none'){
  Hr; Log "COMPANIONS - official installation guidance"
  if($Companions -eq 'plannotator' -or $Companions -eq 'both'){
    Log "Plannotator: https://plannotator.ai/  docs: https://docs.plannotator.ai/"
    Log "Install using its official documented integration; not downloaded automatically."
  }
  if($Companions -eq 'cloudflare' -or $Companions -eq 'both'){
    Log "Cloudflare Security Audit: https://github.com/cloudflare/security-audit-skill"
    Log "Official skill dir: .../tree/main/skills/security-audit (id: security-audit)"
    Log "Verify source, preserve MIT license and notices, record upstream commit."
    Log "Do not replace an existing user-owned security-audit without permission."
  }
  Hr
}
Log "Installation complete. Verify discovery with tests/prompts.json and record"
Log "results in docs/compatibility-matrix.md."
exit 0
