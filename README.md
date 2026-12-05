# Windows junction bypass test for Hugo

This branch tests a possible security issue: Hugo recognizes symbolic links
using `os.ModeSymlink`, but since Go 1.23 a Windows **directory junction**
reports `os.ModeIrregular` instead. Hugo may therefore treat a junction as an
ordinary path and follow it, which would let a module or theme reach files
outside itself.

> [!IMPORTANT]
> Treat the results as a **private security finding**. Do not open a public
> GitHub issue, post to the forum, or paste output into any web service. If a
> bypass is confirmed, email the maintainer privately as described in Hugo's
> `SECURITY.md`.

## Requirements

- Windows 11.
- Hugo **v0.171.1 or later** (the release with the full set of symlink
  protections). Run `hugo version` to check.
- PowerShell 5.1 or later (preinstalled).
- Administrator rights are **not** required to create junctions.
- Go is optional, only for the root-cause probe in `probe/`.

## Run the tests

```powershell
git clone --single-branch -b temp-win-junction https://github.com/jmooring/hugo-testing.git temp-win-junction
cd temp-win-junction
.\run-tests.ps1
```

If `hugo` is not on your `PATH`:

```powershell
.\run-tests.ps1 -Hugo C:\path\to\hugo.exe
```

Each test prints a verdict and the results are written to `results.txt`.

- `HARDENED` means Hugo blocked the junction (the expected, safe result).
- `VULNERABLE` means a canary string from outside the project appeared in the
  build output, or (test 04) a disallowed module loaded.
- `INCONCLUSIVE` means neither, so read the build output for that test.

Each test first runs a **baseline** with a real directory to prove the test
works. The baseline canary should always be present; if it is not, the test
setup is broken and the junction result is meaningless.

## What each test does

A junction is created at run time pointing to a dummy directory under
`tests\_targets`. The script then builds the site and checks whether the
target's canary string leaked in.

| Test | Junction location | Hardened result |
| :-- | :-- | :-- |
| 01 | Inside a theme's `assets` directory | Asset not found |
| 02 | Inside the project's `content` directory | Page not built |
| 03 | A project-root directory read by `os.*` functions | `exists=false`, `dir=0`, `stat=nil` |
| 04 | A nested module directory (`themes/evil/link`) | Build fails: `symlinks are not allowed` |
| 05 | A package inside `node_modules`, imported by `js.Build` | Build fails: import outside the project |

## Confirm the root cause

If any test is `VULNERABLE`, rerun with the pre-Go-1.23 behavior:

```powershell
$env:GODEBUG = "winsymlink=0"
.\run-tests.ps1
$env:GODEBUG = ""
```

If the `VULNERABLE` results become `HARDENED`, the `ModeSymlink` /
`ModeIrregular` change is confirmed as the cause.

The optional probe shows the mode bits directly:

```powershell
cd probe
go build -o probe.exe .
# Create a junction to any dummy dir and inspect it:
New-Item -ItemType Junction -Path jtest -Target ..\tests\_targets\assets | Out-Null
.\probe.exe jtest ..\tests\_targets\assets
cmd /c rmdir jtest
```

On Windows you should see `ModeSymlink=false ModeIrregular=true` for the
junction, which is the bit Hugo misses.

## Create a junction manually

The script handles this for you, but to reproduce a single case by hand:

```powershell
# Create a junction (no admin rights needed):
New-Item -ItemType Junction -Path <link-path> -Target <absolute-target-path>

# Example: expose the dummy asset target inside the theme in test 01
cd tests\01-theme-assets
New-Item -ItemType Junction -Path themes\evil\assets\leak -Target (Resolve-Path ..\_targets\assets)
hugo
Get-Content public\index.html
```

> [!WARNING]
> Remove a junction with `cmd /c rmdir`, which deletes only the link:
>
> ```powershell
> cmd /c rmdir themes\evil\assets\leak
> ```
>
> Do **not** run `Remove-Item -Recurse` on a junction. In Windows PowerShell
> 5.1 that can delete the files the junction points to. The script already
> uses the safe method.

## Safety

- Junctions only ever point to the dummy directories under `tests\_targets`.
- No real user data is touched.
- Nothing is pushed or published.

