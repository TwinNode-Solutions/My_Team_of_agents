# Copies the bundle's skills and agents into a project (-Project <folder>) or, with no -Project, into your user folder.
param([string]$Project, [switch]$Force)
$ErrorActionPreference = 'Stop'
$base = if ($Project) { (Resolve-Path $Project).Path } else { $HOME }
$target = Join-Path $base '.claude'
foreach ($kind in 'skills', 'agents') {
  $from = Join-Path $PSScriptRoot $kind
  New-Item -ItemType Directory -Force (Join-Path $target $kind) | Out-Null
  foreach ($item in Get-ChildItem $from) {
    $to = Join-Path (Join-Path $target $kind) $item.Name
    if ((Test-Path $to) -and -not $Force) { Write-Host "kept (already there): $kind\$($item.Name)"; continue }
    if (Test-Path $to) { Remove-Item -Recurse -Force $to }
    Copy-Item -Recurse $item.FullName $to
    Write-Host "installed: $kind\$($item.Name)"
  }
}
