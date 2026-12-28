#Requires -Version 7
<#
.SYNOPSIS
  Branche le socle DevOps dans le « cœur » de chaque IA installée sur le poste. Idempotent. Windows + PowerShell 7 ; lancer d'abord avec -Check pour voir ce qui changerait, sans rien écrire.

.DESCRIPTION
  Claude Code : bloc géré dans ~/.claude/CLAUDE.md qui importe AGENTS.md (lecture en direct),
                skills liées par jonction (en direct), sous-agents copiés dans ~/.claude/agents.
  Codex       : bloc géré dans ~/.codex/AGENTS.md (copie), skills liées dans ~/.agents/skills.
  Antigravity : règle globale ~/.gemini/config/rules/agent-foundry.md (copie), skills dans ~/.gemini/config/skills.
  Cursor      : skills liées dans ~/.cursor/skills si le dossier existe ; les « User Rules » se collent à la main
                (texte prêt dans adapters/cursor-user-rules.md).
  Le contenu hors des blocs gérés n'est jamais modifié. Chaque fichier partagé (CLAUDE.md, AGENTS.md de Codex) garde une copie *.socle-backup avant modification.

.PARAMETER Check     N'écrit rien : liste ce qui changerait. Code de sortie 1 s'il y a un écart.
.PARAMETER Quiet     N'affiche qu'une ligne de résumé (utilisé par les hooks Git).
.PARAMETER Uninstall Retire tout ce que le socle a posé.
#>
[CmdletBinding()]
param([switch]$Check, [switch]$Quiet, [switch]$Uninstall)

$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$RootFwd = $Root -replace '\\', '/'
$H = if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }
$Begin = '<!-- >>> agent-foundry : bloc géré par install.ps1 du socle, ne pas éditer à la main -->'
$End = '<!-- <<< agent-foundry -->'
$Utf8 = [Text.UTF8Encoding]::new($false)
$SkillDirs = @(Get-ChildItem (Join-Path $Root 'skills') -Directory)
$script:Changes = [Collections.Generic.List[string]]::new()

function Write-Info([string]$Message) { if (-not $Quiet) { Write-Host $Message } }
function Read-Text([string]$Path) { if (Test-Path -LiteralPath $Path) { [IO.File]::ReadAllText($Path) } else { '' } }
function Normalize([string]$Path) { ($Path -replace '\\', '/').TrimEnd('/') }

function Save-Text([string]$Path, [string]$Text, [switch]$Backup) {
    if ((Read-Text $Path) -ceq $Text) { return }
    $script:Changes.Add($Path)
    if ($Check) { return }
    $dir = Split-Path $Path
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    if ($Backup -and (Test-Path -LiteralPath $Path)) { Copy-Item -LiteralPath $Path "$Path.socle-backup" -Force }
    [IO.File]::WriteAllText($Path, $Text, $Utf8)
}

function Remove-Managed([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) { return }
    $script:Changes.Add("(retiré) $Path")
    if (-not $Check) { Remove-Item -LiteralPath $Path -Force }
}

# Remplace (ou ajoute, ou retire) le bloc géré dans un fichier, sans toucher au reste.
function Set-Block([string]$Path, [string]$Body) {
    $text = Read-Text $Path
    $pattern = [regex]::Escape($Begin) + '[\s\S]*?' + [regex]::Escape($End) + '\r?\n?'
    $block = if ($Uninstall) { '' } else { "$Begin`n$Body`n$End`n" }
    if ([regex]::IsMatch($text, $pattern)) {
        $new = [regex]::Replace($text, $pattern, [Text.RegularExpressions.MatchEvaluator] { param($m) $block })
        if ($Uninstall) { $new = $new -replace '(\r?\n){2,}$', "`n" }
    } elseif ($Uninstall) {
        return
    } else {
        $sep = if ($text.Length -eq 0) { '' } elseif ($text.EndsWith("`n")) { "`n" } else { "`n`n" }
        $new = $text + $sep + $block
    }
    Save-Text $Path $new -Backup
}

function Test-OurJunction($Item) {
    $Item.LinkType -eq 'Junction' -and (Normalize "$($Item.Target)").StartsWith((Normalize $Root), 'OrdinalIgnoreCase')
}

# Lie chaque skill du socle dans un dossier de skills, et retire les liens vers des skills supprimées.
function Sync-Skills([string]$SkillsHome) {
    if (Test-Path -LiteralPath $SkillsHome) {
        foreach ($item in Get-ChildItem -LiteralPath $SkillsHome -Directory -Force) {
            if ((Test-OurJunction $item) -and ($Uninstall -or -not (Test-Path -LiteralPath "$($item.Target)"))) {
                $script:Changes.Add("(lien retiré) $($item.FullName)")
                if (-not $Check) { [IO.Directory]::Delete($item.FullName) }
            }
        }
    }
    if ($Uninstall) { return }
    foreach ($skill in $SkillDirs) {
        $link = Join-Path $SkillsHome $skill.Name
        if (Test-Path -LiteralPath $link) {
            $item = Get-Item -LiteralPath $link -Force
            if (-not (Test-OurJunction $item)) { Write-Warning "$link existe et n'appartient pas au socle : laissé tel quel." }
            continue
        }
        $script:Changes.Add("(lien) $link")
        if ($Check) { continue }
        New-Item -ItemType Directory -Force -Path $SkillsHome | Out-Null
        New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
    }
}

# Copie les sous-agents Claude ; un manifeste permet de retirer ceux qui ont disparu du socle.
function Sync-ClaudeAgents([string]$AgentsHome) {
    $manifest = Join-Path $AgentsHome '.socle-manifest'
    $previous = @((Read-Text $manifest) -split "`n" | Where-Object { $_.Trim() })
    $current = if ($Uninstall) { @() } else { @(Get-ChildItem (Join-Path $Root 'agents') -Filter *.md | ForEach-Object Name) }
    foreach ($name in $previous) {
        if ($name -notin $current) { Remove-Managed (Join-Path $AgentsHome $name) }
    }
    foreach ($name in $current) {
        Save-Text (Join-Path $AgentsHome $name) ((Read-Text (Join-Path $Root "agents/$name")) -replace '<chemin-du-socle>', $RootFwd)
    }
    if ($Uninstall) { Remove-Managed $manifest } else { Save-Text $manifest (($current -join "`n") + "`n") }
}

$agentsMd = Read-Text (Join-Path $Root 'AGENTS.md')
$installed = [Collections.Generic.List[string]]::new()

# --- Claude Code ---
$claude = Join-Path $H '.claude'
if (Test-Path -LiteralPath $claude) {
    Set-Block (Join-Path $claude 'CLAUDE.md') @"
# agent-foundry (source : $RootFwd — modifier là-bas, jamais ici)
@$RootFwd/AGENTS.md
"@
    Sync-Skills (Join-Path $claude 'skills')
    Sync-ClaudeAgents (Join-Path $claude 'agents')
    $installed.Add('Claude Code')
}

# --- Codex ---
$codex = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $H '.codex' }
if (Test-Path -LiteralPath $codex) {
    Set-Block (Join-Path $codex 'AGENTS.md') "<!-- Copie de $RootFwd/AGENTS.md, resynchronisée par install.ps1 -->`n$agentsMd"
    Sync-Skills (Join-Path $H '.agents/skills')
    $installed.Add('Codex')
}

# --- Antigravity / Gemini ---
$gemini = Join-Path $H '.gemini'
if (Test-Path -LiteralPath $gemini) {
    $rule = Join-Path $gemini 'config/rules/agent-foundry.md'
    if ($Uninstall) { Remove-Managed $rule } else {
        Save-Text $rule @"
---
trigger: always_on
description: agent-foundry — règles de base pour tout projet (copie de $RootFwd/AGENTS.md, gérée par install.ps1)
---

$agentsMd
"@
    }
    Sync-Skills (Join-Path $gemini 'config/skills')
    $installed.Add('Antigravity')
}

# --- Cursor ---
$cursor = Join-Path $H '.cursor'
if (Test-Path -LiteralPath $cursor) {
    Sync-Skills (Join-Path $cursor 'skills')
    $installed.Add('Cursor (skills)')
}

# --- Résumé ---
$mode = if ($Check) { 'vérification' } elseif ($Uninstall) { 'désinstallation' } else { 'installation' }
if ($Quiet) {
    if ($script:Changes.Count) { Write-Host "agent-foundry : $($script:Changes.Count) élément(s) resynchronisé(s) ($($installed -join ', '))." }
} else {
    Write-Host "agent-foundry — $mode depuis $RootFwd"
    Write-Host "IA détectées : $(if ($installed.Count) { $installed -join ', ' } else { 'aucune' })"
    if ($script:Changes.Count) { $script:Changes | ForEach-Object { Write-Host "  - $_" } } else { Write-Host '  Rien à changer : tout est à jour.' }
    if (-not $Uninstall) {
        Write-Host ''
        Write-Host 'Cursor : coller une fois adapters/cursor-user-rules.md dans Cursor Settings > Rules > User Rules.'
    }
}
if ($Check -and $script:Changes.Count) { exit 1 }
