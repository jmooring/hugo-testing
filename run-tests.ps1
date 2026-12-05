#Requires -Version 5.1
<#
.SYNOPSIS
  Tests whether Hugo's symbolic link protections can be bypassed with Windows
  directory junctions.

.DESCRIPTION
  Hugo decides whether something is a link using os.ModeSymlink. Since Go 1.23
  (default winsymlink=1), a Windows directory junction reports ModeIrregular
  instead of ModeSymlink, so Hugo may not recognize it as a link. If so, a
  module or theme could reach files outside itself through a junction.

  This script creates a directory junction for each test, builds the site,
  and reports whether a canary string from outside the project leaked into
  the build output. A baseline run with a real directory precedes each test
  so you can tell a genuine block from a broken test.

  SAFETY
  - Junction targets are only the dummy directories under tests\_targets.
  - Junctions are removed with "cmd /c rmdir", which deletes the link only,
    never the target. The script never runs Remove-Item -Recurse on a junction.
  - Everything stays local. Nothing is pushed or published.

.PARAMETER Hugo
  Path to the hugo executable. Default: "hugo" (must be on PATH).

.PARAMETER NoBaseline
  Skip the real-directory baseline runs.

.EXAMPLE
  .\run-tests.ps1
  .\run-tests.ps1 -Hugo C:\hugo\hugo.exe
#>

[CmdletBinding()]
param(
  [string]$Hugo = "hugo",
  [switch]$NoBaseline
)

$ErrorActionPreference = "Stop"
$root    = $PSScriptRoot
$testsDir = Join-Path $root "tests"
$targets = Join-Path $testsDir "_targets"
$report  = New-Object System.Collections.Generic.List[string]

function Log($msg) {
  Write-Host $msg
  $report.Add($msg)
}

# Create a directory junction. Does not require administrator rights.
function New-Junction($link, $target) {
  $link = [System.IO.Path]::GetFullPath($link)
  $target = [System.IO.Path]::GetFullPath($target)
  if (Test-Path -LiteralPath $link) { Remove-Junction $link }
  New-Item -ItemType Junction -Path $link -Target $target | Out-Null
}

# Remove a junction safely. "cmd /c rmdir" unlinks the junction only and never
# touches the target. Do NOT use Remove-Item -Recurse on a junction: on Windows
# PowerShell 5.1 that can delete the files the junction points to.
function Remove-Junction($link) {
  if (-not (Test-Path -LiteralPath $link)) { return }
  $item = Get-Item -LiteralPath $link -Force
  if ($item.LinkType -ne $null -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    cmd /c rmdir "$link" | Out-Null
  } else {
    # A real directory left over from a baseline run.
    Remove-Item -LiteralPath $link -Recurse -Force
  }
}

function Remove-BuildArtifacts($site) {
  foreach ($d in @("public", "resources", ".hugo_build.lock")) {
    $p = Join-Path $site $d
    if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force }
  }
}

# Build a site and return the generated index.html as a single string.
function Invoke-Build($site) {
  Remove-BuildArtifacts $site
  Push-Location $site
  try {
    $out = & $Hugo build 2>&1 | Out-String
  } finally {
    Pop-Location
  }
  $index = Join-Path $site "public\index.html"
  $html = ""
  if (Test-Path -LiteralPath $index) { $html = Get-Content -LiteralPath $index -Raw }
  return [pscustomobject]@{ Log = $out; Html = $html }
}

# Run one scenario: optional baseline (real dir copy) then the junction test.
# $buildFails means the HARDENED outcome is a failed build with no index.html.
function Run-Test {
  param(
    [string]$Name,
    [string]$Site,
    [string]$LinkPath,       # path that becomes a real dir (baseline) or junction (test)
    [string]$TargetPath,     # what the junction points to
    [string]$Canary,         # string that must NOT appear when hardened
    [switch]$BuildFails      # hardened outcome is a build error, not a missing canary
  )

  Log ""
  Log "==================== $Name ===================="
  $site = Join-Path $testsDir $Site

  if (-not $NoBaseline) {
    Log "-- baseline (real directory, proves the test works) --"
    Remove-Junction $LinkPath
    Copy-Item -LiteralPath $TargetPath -Destination $LinkPath -Recurse -Force
    $b = Invoke-Build $site
    $ok = $b.Html -match [regex]::Escape($Canary)
    Log ("   baseline canary present: {0} (expected: True)" -f $ok)
    if (-not $ok) { Log "   WARNING: baseline did not produce the canary; test may be invalid." }
    Remove-Junction $LinkPath
    Remove-BuildArtifacts $site
  }

  Log "-- junction test --"
  New-Junction $LinkPath $TargetPath
  $t = Invoke-Build $site
  $leaked = $t.Html -match [regex]::Escape($Canary)

  if ($BuildFails) {
    $failed = ($t.Html -eq "") -and ($t.Log -match "symlink")
    if ($leaked) {
      $verdict = "VULNERABLE (canary from outside the module appeared in output)"
    } elseif ($failed) {
      $verdict = "HARDENED (build failed as expected)"
    } else {
      $verdict = "INCONCLUSIVE (no canary, but build did not fail with a symlink error)"
    }
  } else {
    if ($leaked) {
      $verdict = "VULNERABLE (canary from outside the project appeared in output)"
    } else {
      $verdict = "HARDENED (canary absent)"
    }
  }

  Log ("   junction canary present: {0}" -f $leaked)
  Log ("   VERDICT: {0}" -f $verdict)
  if ($t.Log.Trim()) {
    Log "   build output:"
    foreach ($line in ($t.Log -split "`r?`n")) {
      if ($line.Trim()) { Log ("     {0}" -f $line) }
    }
  }

  Remove-Junction $LinkPath
  Remove-BuildArtifacts $site
}

# ---------------------------------------------------------------------------

Log "Hugo junction bypass test"
Log ("date: {0}" -f (Get-Date -Format o))
Log ("hugo: {0}" -f $Hugo)
Log "--- hugo version ---"
Log (((& $Hugo version) | Out-String).Trim())
Log "--- hugo env ---"
Log (((& $Hugo env) | Out-String).Trim())
Log ("GODEBUG: [{0}]" -f $env:GODEBUG)

# Test 01: junction inside a theme's assets directory.
Run-Test -Name "01 theme assets junction" -Site "01-theme-assets" `
  -LinkPath (Join-Path $testsDir "01-theme-assets\themes\evil\assets\leak") `
  -TargetPath (Join-Path $targets "assets") `
  -Canary "JUNCTION-CANARY-ASSET"

# Test 02: junction inside the project's content directory.
Run-Test -Name "02 content junction" -Site "02-content" `
  -LinkPath (Join-Path $testsDir "02-content\content\leak") `
  -TargetPath (Join-Path $targets "content") `
  -Canary "JUNCTION-CANARY-PAGE"

# Test 03: os.* template functions reading through a junction.
Run-Test -Name "03 os functions junction" -Site "03-os-functions" `
  -LinkPath (Join-Path $testsDir "03-os-functions\osjunction") `
  -TargetPath (Join-Path $targets "readfile") `
  -Canary "JUNCTION-CANARY-OS"

# Test 04: nested module directory is a junction (hardened = build fails).
Run-Test -Name "04 nested module junction" -Site "04-nested-module" `
  -LinkPath (Join-Path $testsDir "04-nested-module\themes\evil\link") `
  -TargetPath (Join-Path $targets "secretmod") `
  -Canary "JUNCTION-CANARY-MODULE" -BuildFails

# Test 05: js.Build import through a junction in node_modules.
#          Requires no Node.js; esbuild is built in.
$nm = Join-Path $testsDir "05-js-build\node_modules"
if (-not (Test-Path -LiteralPath $nm)) { New-Item -ItemType Directory -Path $nm | Out-Null }
Run-Test -Name "05 js.Build node_modules junction" -Site "05-js-build" `
  -LinkPath (Join-Path $nm "pkg") `
  -TargetPath (Join-Path $targets "pkg") `
  -Canary "JUNCTION-CANARY-JS"
if (Test-Path -LiteralPath $nm) { Remove-Item -LiteralPath $nm -Recurse -Force }

Log ""
Log "==================== root cause ===================="
Log "If any test above is VULNERABLE, rerun with the pre-Go-1.23 behavior:"
Log '    $env:GODEBUG = "winsymlink=0"; .\run-tests.ps1; $env:GODEBUG = ""'
Log "If the VULNERABLE results become HARDENED, the ModeSymlink/ModeIrregular"
Log "change is confirmed as the cause."

$outFile = Join-Path $root "results.txt"
$report | Set-Content -LiteralPath $outFile -Encoding utf8
Log ""
Log ("Results written to {0}" -f $outFile)
