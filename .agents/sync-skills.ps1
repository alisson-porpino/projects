# Copia as skills próprias (fonte única: .agents/skills/) para as pastas lidas por cada agente.
# Skills openspec-* são geradas pelo `openspec update` e ficam de fora.
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $PSScriptRoot 'skills'
$targets = @('.claude/skills', '.gemini/skills', '.github/skills') | ForEach-Object { Join-Path $root $_ }

$own = Get-ChildItem -Path $source -Directory | Where-Object { $_.Name -notlike 'openspec-*' }

foreach ($target in $targets) {
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    # Remove cópias de skills próprias que deixaram de existir na fonte
    Get-ChildItem -Path $target -Directory |
        Where-Object { $_.Name -notlike 'openspec-*' -and $own.Name -notcontains $_.Name -and (Test-Path (Join-Path $_.FullName '.synced')) } |
        ForEach-Object { Remove-Item -Recurse -Force $_.FullName }
    foreach ($skill in $own) {
        $dest = Join-Path $target $skill.Name
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Recurse -Path $skill.FullName -Destination $dest
        New-Item -ItemType File -Path (Join-Path $dest '.synced') -Force | Out-Null
    }
    Write-Output "$target <- $($own.Name -join ', ')"
}
