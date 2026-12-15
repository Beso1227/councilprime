# Project Counsel - safe uninstaller (Windows PowerShell)
# Removes only Project Counsel-owned files. Never deletes shared parent dirs,
# user-managed skills, or unrelated config. Companions are managed separately.
param(
  [string]$Agent, [string]$Project = (Get-Location).Path,
  [switch]$Yes, [switch]$Global, [switch]$Local
)
$Src = Split-Path -Parent $PSScriptRoot
function Log($m){ Write-Host "[PC] $m" }
function Err($m){ Write-Error "[PC] $m" }

$scope = 'local'
if($Global){ $scope = 'global' }
$agents = @(
  @{ id='opencode';       global=Join-Path $env:USERPROFILE '.config\opencode\skills' },
  @{ id='codex';          global=Join-Path $env:USERPROFILE '.codex\skills' },
  @{ id='claude-code';    global=Join-Path $env:USERPROFILE '.claude\skills' },
  @{ id='cursor';         global=Join-Path $env:USERPROFILE '.cursor\rules' },
  @{ id='windsurf';       global=Join-Path $env:USERPROFILE '.windsurf\rules' },
  @{ id='gemini-cli';     global=Join-Path $env:USERPROFILE '.gemini\skills' },
  @{ id='github-copilot'; global=Join-Path $env:USERPROFILE '.config\github-copilot\skills' },
  @{ id='cline';          global=Join-Path $env:USERPROFILE '.cline\rules' },
  @{ id='roo-code';       global=Join-Path $env:USERPROFILE '.roo\rules' }
)
function GlobalFor($id){
  foreach($a in $agents){ if($a.id -eq $id){ return $a.global } }
  return (Join-Path $env:USERPROFILE ('skills\' + $id))
}
function DestFor($id,$base,$project,$scope){
  if($scope -eq 'global'){ return Join-Path $base 'project-counsel' }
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

Log "PROJECT COUNSEL - UNINSTALL"
$targets = @()
foreach($a in $agents){
  if($Agent -and $Agent -ne $a.id){ continue }
  $d = DestFor $a.id (GlobalFor $a.id) $Project $scope
  if(Test-Path $d){ $targets += $d }
}
if($Agent){
  $known = $false
  foreach($a in $agents){ if($a.id -eq $Agent){ $known = $true } }
  if(-not $known -and $Agent -match '^[a-z0-9][a-z0-9-]*$'){
    if($scope -eq 'global'){
      $d = Join-Path (Join-Path (Join-Path $env:USERPROFILE '.config') $Agent) 'skills\project-counsel'
    } else {
      $d = Join-Path $Project ('.agents\' + $Agent + '\project-counsel')
    }
    if(Test-Path $d){ $targets += $d }
  }
}
if($targets.Count -eq 0){ Log "No Project Counsel installation found."; exit 0 }

Log "Will remove (Project Counsel-owned only):"
foreach($d in $targets){ Log "  - $d" }
if(-not $Yes){
  $ans = Read-Host "Remove these directories? [y/N]"
  if($ans -ne 'y' -and $ans -ne 'Y' -and $ans -ne 'yes' -and $ans -ne 'YES'){ Log "Cancelled."; exit 0 }
}
foreach($d in $targets){
  if(Test-Path (Join-Path $d 'SKILL.md')){
    Remove-Item $d -Recurse -Force
    Log "Removed: $d"
    if($d -match '[\\/]\.codex[\\/]skills[\\/]project-counsel$'){
      $adir = Join-Path (Split-Path -Parent (Split-Path -Parent $d)) 'agents'
      $marker = Join-Path $adir '.pc-managed-openai-yaml'
      if(Test-Path $marker){
        $yaml = Join-Path $adir 'openai.yaml'
        if(Test-Path $yaml){ Remove-Item $yaml -Force }
        Remove-Item $marker -Force
        Log "Removed managed config: $yaml"
      }
    }
  } else {
    Err "Refusing to remove unrecognized directory: $d"
  }
}
Log "Companions are managed separately (Plannotator, Cloudflare Security Audit)."
Log "Uninstall complete."
exit 0
