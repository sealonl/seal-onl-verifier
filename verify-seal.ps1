param (
    [Parameter(Mandatory=$true)]
    [string]$FilePath,

    [Parameter(Mandatory=$true)]
    [string]$ExpectedSeal
)

if (-not (Test-Path -Path $FilePath -PathType Leaf)) {
    Write-Error "File not found: $FilePath"
    exit 1
}

$CleanExpected = $ExpectedSeal.Trim().ToLower()
$ActualHash = (Get-FileHash -Path $FilePath -Algorithm SHA512).Hash.ToLower()

if ($ActualHash -eq $CleanExpected) {
    Write-Host "MATCH: File integrity verified bit-for-bit (SHA-512)." -ForegroundColor Green
    exit 0
} else {
    Write-Host "MISMATCH: File has been altered or does not match the expected seal." -ForegroundColor Red
    Write-Host "Expected: $CleanExpected"
    Write-Host "Actual:   $ActualHash"
    exit 1
}
