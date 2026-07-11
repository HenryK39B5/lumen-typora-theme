$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src'
$entries = @(
    'lumen-azure-light.css',
    'lumen-azure-dark.css',
    'lumen-forest-light.css',
    'lumen-forest-dark.css'
)
$requiredTokens = @(
    '--color-bg', '--color-surface', '--color-surface-muted',
    '--color-text', '--color-text-muted', '--color-heading',
    '--color-accent', '--color-accent-strong', '--color-accent-interactive',
    '--color-accent-soft', '--color-border', '--color-selection',
    '--color-focus', '--shadow-subtle', '--shadow-elevated',
    '--font-reading', '--font-ui', '--font-code'
)
$failures = [System.Collections.Generic.List[string]]::new()

foreach ($entry in $entries) {
    $path = Join-Path $src $entry
    if (-not (Test-Path $path)) {
        $failures.Add("Missing entry: $entry")
        continue
    }

    $content = Get-Content -Raw $path
    if ($content -notmatch '@import\s+"lumen-series/_base\.css";') {
        $failures.Add("Incorrect import: $entry")
    }
    foreach ($token in $requiredTokens) {
        if ($content -notmatch [regex]::Escape("${token}:")) {
            $failures.Add("Missing $token in $entry")
        }
    }
}

$basePath = Join-Path $src 'lumen-series/_base.css'
if (-not (Test-Path $basePath)) {
    $failures.Add('Missing shared base: lumen-series/_base.css')
} else {
    $base = Get-Content -Raw $basePath
    foreach ($literal in @('#007aff', '#3e69d7', '0, 122, 255', '62, 105, 215')) {
        if ($base -match [regex]::Escape($literal)) {
            $failures.Add("Brand color literal in shared base: $literal")
        }
    }
    foreach ($font in @('var(--font-reading)', 'var(--font-ui)', 'var(--font-code)')) {
        if ($base -notmatch [regex]::Escape($font)) {
            $failures.Add("Shared base does not use $font")
        }
    }
}

foreach ($legacy in @('azure-light.css', 'azure-dark.css', 'azure-series')) {
    if (Test-Path (Join-Path $src $legacy)) {
        $failures.Add("Legacy source remains: $legacy")
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ -ErrorAction Continue }
    exit 1
}

Write-Host 'Lumen theme contract passed.'
