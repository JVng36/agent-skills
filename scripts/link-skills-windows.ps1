$repo = Split-Path $PSScriptRoot -Parent
$destinations = "$HOME\.claude\skills", "$HOME\.agents\skills"
$skills = Get-ChildItem "$repo\skills" -Recurse -Filter SKILL.md

foreach ($destination in $destinations) {
    New-Item -ItemType Directory -Force $destination | Out-Null
    foreach ($skill in $skills) {
        $source = $skill.Directory.FullName
        $link = Join-Path $destination $skill.Directory.Name
        if (Test-Path $link) {
            Write-Output "Already exists, skipped: $link"
        } else {
            New-Item -ItemType Junction -Path $link -Target $source | Out-Null
            Write-Output "Linked: $link"
        }
    }
}