<#
.SYNOPSIS
    Finds the largest folders under a given directory (default: C:\)
.EXAMPLE
    .\Find-LargestFolders.ps1
    .\Find-LargestFolders.ps1 "D:\Downloads"
    .\Find-LargestFolders.ps1 "C:\Users" 2 15
.PARAMETER Path
    Optional root directory to scan (defaults to C:\)
.PARAMETER Depth
    Depth of recursion (defaults to 1)
.PARAMETER Top
    Number of largest folders to show (defaults to 20)
#>

param(
    [string]$Path = "C:\",
    [int]$Depth = 1,
    [int]$Top = 20
)

function Convert-BytesToReadable($bytes) {
    if ($bytes -ge 1TB) { return "{0:N2} TB" -f ($bytes / 1TB) }
    elseif ($bytes -ge 1GB) { return "{0:N2} GB" -f ($bytes / 1GB) }
    elseif ($bytes -ge 1MB) { return "{0:N2} MB" -f ($bytes / 1MB) }
    elseif ($bytes -ge 1KB) { return "{0:N2} KB" -f ($bytes / 1KB) }
    else { return "$bytes B" }
}

Write-Host "🔍 Scanning: $Path (Depth = $Depth)" -ForegroundColor Cyan
if (-not (Test-Path $Path)) {
    Write-Host "❌ Path not found: $Path" -ForegroundColor Red
    exit
}

# Collect directories up to given depth
$baseDepth = ($Path.TrimEnd('\') -split '\\').Count
$dirs = Get-ChildItem -LiteralPath $Path -Directory -Recurse -ErrorAction SilentlyContinue |
    Where-Object { (($_.FullName -split '\\').Count -le ($baseDepth + $Depth)) }

# Include root directory itself
$dirs = @((Get-Item -LiteralPath $Path)) + $dirs

# Measure sizes
$results = foreach ($d in $dirs) {
    try {
        $size = (Get-ChildItem -LiteralPath $d.FullName -File -Recurse -ErrorAction SilentlyContinue |
                 Measure-Object -Property Length -Sum).Sum
        [PSCustomObject]@{
            Folder = $d.FullName
            SizeBytes = [long]$size
            Size = Convert-BytesToReadable $size
        }
    } catch {
        Write-Verbose "Skipping $($d.FullName)"
    }
}

# Sort and display
$results |
    Sort-Object SizeBytes -Descending |
    Select-Object -First $Top |
    Format-Table @{n='Size';e={$_.Size}}, Folder -AutoSize

Write-Host "`n✅ Done. Displaying top $Top largest folders under $Path" -ForegroundColor Green