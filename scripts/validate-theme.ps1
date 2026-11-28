$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src'
$baseDir = Join-Path $src 'lumen-series'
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
    [regex]::Matches($content, '(?m)^\s*(--[\w-]+)\s*:\s*([^;]+);') | ForEach-Object {
        $tokenMap[$_.Groups[1].Value] = $_.Groups[2].Value.Trim()
    }

    $bodyContrast = Get-ContrastRatio $tokenMap['--color-text'] $tokenMap['--color-bg']
    if ($null -eq $bodyContrast -or $bodyContrast -lt 7.0) {
        $failures.Add("Body text contrast in $entry is below 7.0:1: $([Math]::Round($bodyContrast, 2))")
    }

    foreach ($syntaxToken in @('--syntax-comment', '--syntax-heading')) {
        $contrast = Get-ContrastRatio $tokenMap[$syntaxToken] $tokenMap['--component-code-bg']
        if ($null -eq $contrast) {
            $failures.Add("Cannot calculate $syntaxToken contrast in $entry")
        } elseif ($contrast -lt 4.5) {
            $failures.Add("$syntaxToken contrast in $entry is below 4.5:1: $([Math]::Round($contrast, 2))")
        }
    }
}

$basePath = Join-Path $baseDir '_base.css'
if (-not (Test-Path $basePath)) {
    $failures.Add('Missing shared base: lumen-series/_base.css')
} else {
    $baseContent = Get-Content -Raw -Encoding UTF8 $basePath
    $imports = [regex]::Matches($baseContent, '@import\s+"\.\/([^"]+)";') | ForEach-Object { $_.Groups[1].Value }
    if ($imports.Count -lt 5) {
        $failures.Add('Expected modular @import directives in lumen-series/_base.css')
    }
    foreach ($module in $imports) {
        $modulePath = Join-Path $baseDir $module
        if (-not (Test-Path $modulePath)) {
            $failures.Add("Missing imported module: lumen-series/$module")
        }
    }

    # Verify no hardcoded legacy brand literals in any shared module
    Get-ChildItem $baseDir -Filter '*.css' | ForEach-Object {
        $css = Get-Content -Raw -Encoding UTF8 $_.FullName
        foreach ($literal in @('#007aff', '#3e69d7', '#5d8aff', '0, 122, 255', '62, 105, 215')) {
            if ($css -match [regex]::Escape($literal)) {
                $failures.Add("Legacy brand literal '$literal' remains in $($_.Name)")
            }
        }
    }

    # Verify print.css normalizes every token that differs between light and dark modes
    $printPath = Join-Path $baseDir 'print.css'
    if (-not (Test-Path $printPath)) {
        $failures.Add('Missing print module: lumen-series/print.css')
    } else {
        $printCss = Get-Content -Raw -Encoding UTF8 $printPath
        $printRootMatch = [regex]::Match($printCss, '(?s)@media\s+print\s*\{\s*html:root\s*\{(?<tokens>.*?)\n\s*\}')
        $printRootTokens = @{}
        [regex]::Matches($printRootMatch.Groups['tokens'].Value, '(?m)^\s*(--[\w-]+)\s*:\s*([^;]+);') | ForEach-Object {
            $printRootTokens[$_.Groups[1].Value] = $_.Groups[2].Value.Trim()
        }

        foreach ($family in @('azure', 'forest')) {
            $pairTokens = @()
            foreach ($mode in @('light', 'dark')) {
                $entryPath = Join-Path $src "lumen-$family-$mode.css"
                $entryContent = Get-Content -Raw -Encoding UTF8 $entryPath
                $tokenMap = @{}
                [regex]::Matches($entryContent, '(?m)^\s*(--[\w-]+)\s*:\s*([^;]+);') | ForEach-Object {
                    $tokenMap[$_.Groups[1].Value] = $_.Groups[2].Value.Trim()
                }
                $pairTokens += ,$tokenMap
            }

            foreach ($token in $pairTokens[0].Keys) {
                if ($pairTokens[0][$token] -ne $pairTokens[1][$token] -and -not $printRootTokens.ContainsKey($token)) {
                    $failures.Add("Print root does not normalize $family token: $token")
                }
            }
        }
    }
}

foreach ($requiredFile in @(
    'README.md',
    'README.zh-CN.md',
    'CHANGELOG.md',
    'AGENTS.md',
    'Theme_Test_Kitchen_Sink.md',
    'assets/preview/lumen-series-poster-en.png',
    'assets/preview/lumen-series-poster-zh-cn.png'
)) {
    if (-not (Test-Path (Join-Path $root $requiredFile))) {
        $failures.Add("Missing project file: $requiredFile")
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ -ErrorAction Continue }
    exit 1
}

Write-Host 'Lumen theme contract passed.'
