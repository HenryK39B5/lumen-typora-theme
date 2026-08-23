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
    '--theme-color-scheme',
    '--color-bg', '--color-surface', '--color-surface-muted',
    '--color-text', '--color-text-muted', '--color-heading',
    '--color-accent', '--color-accent-strong', '--color-accent-interactive',
    '--color-accent-soft', '--color-border', '--color-selection',
    '--color-focus', '--shadow-subtle', '--shadow-elevated',
    '--print-accent', '--print-accent-strong', '--print-accent-soft',
    '--print-inline-code-bg', '--print-inline-code-text',
    '--component-mermaid-label-bg', '--component-table-row-hover-bg',
    '--component-highlight-bg', '--component-highlight-text',
    '--syntax-heading',
    '--font-reading', '--font-ui', '--font-code'
)
$failures = [System.Collections.Generic.List[string]]::new()

function Get-RelativeLuminance([string]$hex) {
    $match = [regex]::Match($hex, '^#(?<r>[0-9a-fA-F]{2})(?<g>[0-9a-fA-F]{2})(?<b>[0-9a-fA-F]{2})$')
    if (-not $match.Success) {
        return $null
    }

    $channels = @('r', 'g', 'b') | ForEach-Object {
        $value = [Convert]::ToInt32($match.Groups[$_].Value, 16) / 255
        if ($value -le 0.04045) {
            $value / 12.92
        } else {
            [Math]::Pow(($value + 0.055) / 1.055, 2.4)
        }
    }

    return 0.2126 * $channels[0] + 0.7152 * $channels[1] + 0.0722 * $channels[2]
}

function Get-ContrastRatio([string]$foreground, [string]$background) {
    $foregroundLuminance = Get-RelativeLuminance $foreground
    $backgroundLuminance = Get-RelativeLuminance $background
    if ($null -eq $foregroundLuminance -or $null -eq $backgroundLuminance) {
        return $null
    }

    $lighter = [Math]::Max($foregroundLuminance, $backgroundLuminance)
    $darker = [Math]::Min($foregroundLuminance, $backgroundLuminance)
    return ($lighter + 0.05) / ($darker + 0.05)
}

foreach ($entry in $entries) {
    $path = Join-Path $src $entry
    if (-not (Test-Path $path)) {
        $failures.Add("Missing entry: $entry")
        continue
    }

    $content = Get-Content -Raw -Encoding UTF8 $path
    if ($content -notmatch '@import\s+"lumen-series/_base\.css";') {
        $failures.Add("Incorrect import: $entry")
    }
    foreach ($token in $requiredTokens) {
        if ($content -notmatch [regex]::Escape("${token}:")) {
            $failures.Add("Missing $token in $entry")
        }
    }

    $tokenMap = @{}
    [regex]::Matches(
        $content,
        '(?m)^\s*(--[\w-]+)\s*:\s*([^;]+);'
    ) | ForEach-Object {
        $tokenMap[$_.Groups[1].Value] = $_.Groups[2].Value.Trim()
    }
    foreach ($syntaxToken in @('--syntax-comment', '--syntax-heading')) {
        $contrast = Get-ContrastRatio $tokenMap[$syntaxToken] $tokenMap['--component-code-bg']
        if ($null -eq $contrast) {
            $failures.Add("Cannot calculate $syntaxToken contrast in $entry")
        } elseif ($contrast -lt 4.5) {
            $failures.Add(
                "$syntaxToken contrast in $entry is below 4.5:1: $([Math]::Round($contrast, 2))"
            )
        }
    }
}

$basePath = Join-Path $src 'lumen-series/_base.css'
if (-not (Test-Path $basePath)) {
    $failures.Add('Missing shared base: lumen-series/_base.css')
} else {
    $base = Get-Content -Raw -Encoding UTF8 $basePath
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
        'color-scheme:\s*var\(--theme-color-scheme\)',
        '--bg-color:\s*var\(--color-bg\)',
        '--text-color:\s*var\(--color-text\)',
        '--side-bar-bg-color:\s*var\(--component-sidebar-bg\)',
        '--monospace:\s*var\(--font-code\)',
        '\.CodeMirror-focused \.CodeMirror-activeline-background',
        '\.cm-s-inner \.cm-header,[\s\S]{0,120}\.cm-s-inner \.cm-formatting-header[\s\S]{0,180}var\(--syntax-heading\)',
        '\.cm-s-typora-default \.cm-header[\s\S]{0,180}var\(--syntax-heading\)',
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
        '#write\s+a:focus-visible',
        '#write\s+li::marker[\s\S]{0,100}var\(--component-marker\)',
        '#write\s+mark[\s\S]{0,320}var\(--component-highlight-bg\)',
        '#write\s+table:not\(\.md-grid-board\)\s*\{[\s\S]{0,260}display:\s*block[\s\S]{0,260}overflow-x:\s*auto',
        '#write\s+table:not\(\.md-grid-board\)\s+tbody\s+tr:hover\s*>\s*td',
        '\.md-grid-board-wrap\s+table[\s\S]{0,260}table-layout:\s*fixed\s*!important',
        '\.ty-table-edit,[\s\S]{0,160}\.md-table-resize-popover[\s\S]{0,300}var\(--color-surface\)',
        '@media\s+screen\s+and\s+\(max-width:\s*600px\)[\s\S]{0,160}#write\s*\{[\s\S]{0,80}padding:\s*24px\s+20px',
        '--component-inline-code-bg:\s*var\(--print-inline-code-bg\)',
        'print-color-adjust:\s*economy',
        '\.ty-preferences\s*\{[\s\S]{0,460}--component-preferences-bg:\s*#ffffff',
        '\.ty-preferences[\s\S]{0,1900}\.megamenu-menu-panel\s+h1',
        '\.ty-preferences[\s\S]{0,2800}\.nav-group-item\.active[\s\S]{0,320}var\(--print-accent-strong\)',
        '\.ty-preferences[\s\S]{0,3400}\.preference-item-hint[\s\S]{0,180}var\(--component-preferences-text-muted\)',
        '\.ty-preferences\s+h1,[\s\S]{0,320}\.ty-preferences\s+h6\s*\{[\s\S]{0,220}color:\s*var\(--component-preferences-text\)\s*!important',
        '\.ty-preferences\s+\.input-group-header[\s\S]{0,260}var\(--component-preferences-text\)',
        '\.ty-preferences\s+\.input-group-header-hint[\s\S]{0,360}var\(--component-preferences-text-muted\)',
        '@media\s+print\s*\{\s*html:root\s*\{',
        'color-scheme:\s*light',
        '--bg-color:\s*#ffffff',
        '--text-color:\s*#111111',
        '--color-bg:\s*#ffffff',
        '--syntax-keyword:\s*#7b3fa1',
        '--syntax-comment:\s*#65717d',
        'html\s*\{[\s\S]{0,80}font-size:\s*15px',
        '#write\s*\{[\s\S]{0,260}line-height:\s*1\.5',
        '#write\s+table:not\(\.md-grid-board\)\s*\{[\s\S]{0,120}display:\s*table\s*!important[\s\S]{0,120}width:\s*auto\s*!important',
        '#write\s+table:not\(\.md-grid-board\)\s*\{[\s\S]{0,500}margin-left:\s*auto\s*!important',
        '#write\s+table:not\(\.md-grid-board\)\s*\{[\s\S]{0,500}margin-right:\s*auto\s*!important',
        '#write\s+table:not\(\.md-grid-board\)\s+th,\s*#write\s+table:not\(\.md-grid-board\)\s+td[\s\S]{0,500}overflow-wrap:\s*anywhere\s*!important',
        '#write\s+table:not\(\.md-grid-board\)\s+th,\s*#write\s+table:not\(\.md-grid-board\)\s+td[\s\S]{0,500}word-break:\s*break-word\s*!important',
        '#write\s+table:not\(\.md-grid-board\)\s+code[\s\S]{0,180}overflow-wrap:\s*anywhere\s*!important',
        '#write\s+thead\s*\{[\s\S]{0,100}display:\s*table-header-group',
        '#write\s+table:not\(\.md-grid-board\)\s+tr\s*\{[\s\S]{0,140}break-inside:\s*avoid'
    )) {
        if ($base -notmatch $requiredPattern) {
            $failures.Add("Missing regression rule: $requiredPattern")
        }
    }

    if ($base -match '(?s)@media\s+print\s*\{.*body\s*>\s*header') {
        $failures.Add(
            'Print CSS must not claim control of Typora native PDF headers or footers'
        )
    }
    foreach ($literal in @('#007aff', '#5d8aff', '#777', '%23007aff', '%235d8aff', '%23777')) {
        if ($base -match [regex]::Escape($literal)) {
            $failures.Add("Legacy UI literal remains in shared base: $literal")
        }
    }

    if ($base -match 'transition:\s*all') {
        $failures.Add('Shared base still contains transition: all')
    }
    if ($base -match '\[class\*="dark"\]\s+mark') {
        $failures.Add('Highlight styling still depends on a dark class name')
    }
    $tocRuleCount = [regex]::Matches($base, '(?m)^#write \.md-toc\s*\{').Count
    if ($tocRuleCount -ne 1) {
        $failures.Add("Expected one authoritative screen TOC rule, found $tocRuleCount")
    }

    $printRootMatch = [regex]::Match(
        $base,
        '(?s)@media\s+print\s*\{\s*html:root\s*\{(?<tokens>.*?)\n\s*\}'
    )
    $printRootTokens = @{}
    [regex]::Matches(
        $printRootMatch.Groups['tokens'].Value,
        '(?m)^\s*(--[\w-]+)\s*:\s*([^;]+);'
    ) | ForEach-Object {
        $printRootTokens[$_.Groups[1].Value] = $_.Groups[2].Value.Trim()
    }

    foreach ($family in @('azure', 'forest')) {
        $pairTokens = @()
        foreach ($mode in @('light', 'dark')) {
            $entryPath = Join-Path $src "lumen-$family-$mode.css"
            $entryContent = Get-Content -Raw -Encoding UTF8 $entryPath
            $tokenMap = @{}
            [regex]::Matches(
                $entryContent,
                '(?m)^\s*(--[\w-]+)\s*:\s*([^;]+);'
            ) | ForEach-Object {
                $tokenMap[$_.Groups[1].Value] = $_.Groups[2].Value.Trim()
            }
            $pairTokens += ,$tokenMap
        }

        foreach ($token in $pairTokens[0].Keys) {
            if (
                $pairTokens[0][$token] -ne $pairTokens[1][$token] -and
                -not $printRootTokens.ContainsKey($token)
            ) {
                $failures.Add(
                    "Print root does not normalize $family token: $token"
                )
            }
        }
    }
}

$testDocumentPath = Join-Path $root 'Theme_Test_Kitchen_Sink.md'
if (-not (Test-Path $testDocumentPath)) {
    $failures.Add('Missing manual test document: Theme_Test_Kitchen_Sink.md')
} else {
    $testDocument = Get-Content -Raw -Encoding UTF8 $testDocumentPath
    if ($testDocument -notmatch '(?ms)^```markdown\r?\n\# [^\r\n]+\r?\n\#\# [^\r\n]+\r?\n\#\#\# [^\r\n]+') {
        $failures.Add('Missing Markdown heading contrast sample in Theme_Test_Kitchen_Sink.md')
    }
    foreach ($sample in @(
        '<kbd>Ctrl</kbd>\s*\+\s*<kbd>/</kbd>',
        '\|\s*Retry\s*\|\s*3\s*\|',
        'TurnoverRatio',
        'Resize table grid',
        '2026-08-15'
    )) {
        if ($testDocument -notmatch $sample) {
            $failures.Add("Missing usability sample in Theme_Test_Kitchen_Sink.md: $sample")
        }
    }
}

$readmePath = Join-Path $root 'README.md'
$readmeZhPath = Join-Path $root 'README.zh-CN.md'
$changelogPath = Join-Path $root 'CHANGELOG.md'
$posterEnPath = Join-Path $root 'assets/preview/lumen-series-poster-en.png'
$posterZhPath = Join-Path $root 'assets/preview/lumen-series-poster-zh-cn.png'
$legacyPosterPath = Join-Path $root 'assets/preview/legacy-azure-series-poster.png'

foreach ($requiredFile in @($readmePath, $readmeZhPath, $posterEnPath, $posterZhPath)) {
    if (-not (Test-Path $requiredFile)) {
        $failures.Add("Missing release file: $($requiredFile.Substring($root.Length + 1))")
    }
}
if (Test-Path $legacyPosterPath) {
    $failures.Add('Legacy poster remains: assets/preview/legacy-azure-series-poster.png')
}

$readme = if (Test-Path $readmePath) { Get-Content -Raw -Encoding UTF8 $readmePath } else { '' }
$readmeZh = if (Test-Path $readmeZhPath) { Get-Content -Raw -Encoding UTF8 $readmeZhPath } else { '' }
if (-not (Test-Path $changelogPath)) {
    $failures.Add('Missing CHANGELOG.md')
} else {
    $changelog = Get-Content -Raw -Encoding UTF8 $changelogPath
    foreach ($requiredPattern in @(
        '## v1\.1\.0 - 2026-08-23',
        'Final visual acceptance was completed in Typora'
    )) {
        if ($changelog -notmatch $requiredPattern) {
            $failures.Add("Missing changelog contract: $requiredPattern")
        }
    }
}
foreach ($requiredPattern in @(
    'PDF - Lumen Azure[^\r\n]{0,160}Lumen Azure Light',
    'PDF - Lumen Forest[^\r\n]{0,160}Lumen Forest Light',
    'Current Theme'
)) {
    if ($readme -notmatch $requiredPattern) {
        $failures.Add("Missing README export guidance: $requiredPattern")
    }
}

foreach ($contract in @(
    @($readme, 'README.md', 'README\.zh-CN\.md'),
    @($readme, 'README.md', 'assets/preview/lumen-series-poster-en\.png'),
    @($readmeZh, 'README.zh-CN.md', 'README\.md'),
    @($readmeZh, 'README.zh-CN.md', 'assets/preview/lumen-series-poster-zh-cn\.png'),
    @($readmeZh, 'README.zh-CN.md', 'PDF - Lumen Azure'),
    @($readmeZh, 'README.zh-CN.md', 'PDF - Lumen Forest')
)) {
    if ($contract[0] -notmatch $contract[2]) {
        $failures.Add("Missing bilingual release reference in $($contract[1]): $($contract[2])")
    }
}

$agentsPath = Join-Path $root 'AGENTS.md'
if (-not (Test-Path $agentsPath)) {
    $failures.Add('Missing repository workflow: AGENTS.md')
} else {
    $agents = Get-Content -Raw -Encoding UTF8 $agentsPath
    foreach ($requiredPattern in @(
        'must remain uncommitted',
        'explicitly approves committing',
        'Do not amend, squash, rebase'
    )) {
        if ($agents -notmatch $requiredPattern) {
            $failures.Add("Missing AGENTS workflow rule: $requiredPattern")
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
