$ErrorActionPreference = "Stop"

$scriptDir = $PSScriptRoot
if ([string]::IsNullOrEmpty($scriptDir)) {
    $scriptDir = (Get-Location).Path
}

$soundsDir = Join-Path -Path $scriptDir -ChildPath "Sounds"
$luaFile = Join-Path -Path $scriptDir -ChildPath "MaDsRandomMedia.lua"

if (-Not (Test-Path -Path $soundsDir)) {
    Write-Host "Sounds directory not found at $soundsDir!" -ForegroundColor Red
    exit 1
}

$generatedTable = "-- AUTO-GENERATED SOUNDS START`r`nlocal soundCategories = {`r`n"

$totalCategories = 0
$totalSounds = 0

# 1. Process root Sounds folder (Default: "Randomized Sound")
$rootFiles = Get-ChildItem -Path $soundsDir -File | Where-Object { $_.Extension -match '^\.(mp3|ogg)$' }
if ($rootFiles.Count -gt 0) {
    $generatedTable += "    [`"|cFF4B0082Randomized Sound|r`"] = {`r`n"
    foreach ($file in $rootFiles) {
        $generatedTable += '        "Interface\\AddOns\\MaDsRandomMedia\\Sounds\\' + $file.Name + '",' + "`r`n"
        $totalSounds++
    }
    $generatedTable += "    },`r`n"
    $totalCategories++
}

# 2. Process subfolders
$subdirs = Get-ChildItem -Path $soundsDir -Directory
foreach ($dir in $subdirs) {
    $dirFiles = Get-ChildItem -Path $dir.FullName -File | Where-Object { $_.Extension -match '^\.(mp3|ogg)$' }
    if ($dirFiles.Count -gt 0) {
        $categoryName = "|cFF4B0082Random " + $dir.Name + " Sound|r"
        $generatedTable += "    [`"$categoryName`"] = {`r`n"
        foreach ($file in $dirFiles) {
            $generatedTable += '        "Interface\\AddOns\\MaDsRandomMedia\\Sounds\\' + $dir.Name + '\\' + $file.Name + '",' + "`r`n"
            $totalSounds++
        }
        $generatedTable += "    },`r`n"
        $totalCategories++
    }
}

$generatedTable += "}`r`n-- AUTO-GENERATED SOUNDS END"

$luaContent = Get-Content -Path $luaFile -Raw

# Replace the block
$pattern = '(?s)-- AUTO-GENERATED SOUNDS START.*?-- AUTO-GENERATED SOUNDS END'

if ($luaContent -match $pattern) {
    $newLuaContent = $luaContent -replace $pattern, $generatedTable
    $Utf8NoBomEncoding = New-Object System.Text.UTF8Encoding $False
    [System.IO.File]::WriteAllText($luaFile, $newLuaContent, $Utf8NoBomEncoding)
    Write-Host "Success: Updated MaDsRandomMedia.lua with $totalCategories categories and $totalSounds total sound(s)." -ForegroundColor Green
} else {
    Write-Host "Error: Could not find the auto-generated markers in MaDsRandomMedia.lua. Please ensure '-- AUTO-GENERATED SOUNDS START' and END exist." -ForegroundColor Red
    exit 1
}
