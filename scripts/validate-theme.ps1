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
    '--print-accent', '--print-accent-strong', '--print-accent-soft',
    '--print-inline-code-bg', '--print-inline-code-text',
    '--component-mermaid-label-bg',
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

    if ($base -match '(?ms)^\.CodeMirror-activeline-background\s*\{[^}]*var\(--color-accent-soft\)') {
        $failures.Add('CodeMirror active-line rule is not focus-scoped')
    }
    foreach ($requiredPattern in @(
        '\.CodeMirror-focused \.CodeMirror-activeline-background',
        '#typora-sidebar\s+\.file-node-content',
        '#top-titlebar[\s\S]{0,180}color:\s*var\(--color-text\)',
        '\.file-tree-node\.active\s*>\s*\.file-node-background',
        '#write \.md-task-list-item input\[type="checkbox"\][\s\S]{0,700}background-color:\s*transparent\s*!important',
        'svg\[id\^="mermaid"\]\s+text',
        'svg\[id\^="mermaid"\]\s+foreignObject\s*\{[\s\S]{0,120}isolation:\s*isolate',
        '#write h3\.md-focus::before[\s\S]{0,260}content:\s*"//"',
        '#write h3\.md-focus::before[\s\S]{0,520}position:\s*static\s*!important',
        '#write h3\.md-focus::before[\s\S]{0,700}border:\s*0\s*!important',
        '#write h4\.md-focus::before[\s\S]{0,220}display:\s*none\s*!important',
        '--component-inline-code-bg:\s*var\(--print-inline-code-bg\)',
        'body\s*>\s*header[\s\S]{0,300}background:\s*#ffffff\s*!important',
        'print-color-adjust:\s*economy',
        '\.ty-preferences\s*\{[\s\S]{0,420}--component-preferences-bg:\s*#ffffff',
        '\.ty-preferences[\s\S]{0,1800}\.megamenu-menu-panel\s+h1',
        '\.ty-preferences[\s\S]{0,2600}\.nav-group-item\.active[\s\S]{0,320}var\(--print-accent-strong\)',
        '\.ty-preferences[\s\S]{0,3200}\.preference-item-hint[\s\S]{0,180}var\(--component-preferences-text-muted\)'
    )) {
        if ($base -notmatch $requiredPattern) {
            $failures.Add("Missing regression rule: $requiredPattern")
        }
    }
    foreach ($literal in @('#007aff', '#5d8aff', '#777', '%23007aff', '%235d8aff', '%23777')) {
        if ($base -match [regex]::Escape($literal)) {
            $failures.Add("Legacy UI literal remains in shared base: $literal")
        }
    }
}

$readmePath = Join-Path $root 'README.md'
$readme = Get-Content -Raw $readmePath
foreach ($requiredPattern in @(
    'Dark[^\r\n]{0,220}Header and Footer',
    'Lumen Azure Light[^\r\n]{0,100}Lumen Forest Light'
)) {
    if ($readme -notmatch $requiredPattern) {
        $failures.Add("Missing README export guidance: $requiredPattern")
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
