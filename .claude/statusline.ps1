#!/usr/bin/env pwsh
# Claude Code status line: model · dir · total session cost
# Reads the session JSON blob from stdin.

[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$raw = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($raw)) { 'Claude'; exit 0 }

try { $j = $raw | ConvertFrom-Json } catch { 'Claude'; exit 0 }

$model = if ($j.model.display_name) { $j.model.display_name } else { 'Claude' }

$cwd = $j.workspace.current_dir
$dir = if ($cwd) { Split-Path -Path ($cwd -replace '[\\/]+$', '') -Leaf } else { '' }

$cost = 0.0
if ($null -ne $j.cost.total_cost_usd) { $cost = [double]$j.cost.total_cost_usd }
$costStr = $cost.ToString('0.0000', [System.Globalization.CultureInfo]::InvariantCulture)

"$model · $dir · Total cost: `$$costStr"
