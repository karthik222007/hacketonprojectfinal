# PowerShell script to update Gemini API Key
# Usage: .\update-api-key.ps1

Write-Host "`n=== Gemini API Key Setup ===" -ForegroundColor Cyan
Write-Host ""

$currentKey = ""
if (Test-Path .env.local) {
    $content = Get-Content .env.local
    if ($content -match "GEMINI_API_KEY=(.+)") {
        $currentKey = $matches[1]
    }
}

if ($currentKey -and $currentKey -ne "PLACEHOLDER_API_KEY") {
    Write-Host "Current API Key: $($currentKey.Substring(0, [Math]::Min(10, $currentKey.Length)))..." -ForegroundColor Yellow
    Write-Host ""
    $replace = Read-Host "Do you want to replace it? (y/n)"
    if ($replace -ne "y" -and $replace -ne "Y") {
        Write-Host "Cancelled." -ForegroundColor Red
        exit
    }
}

Write-Host ""
Write-Host "Enter your Gemini API Key:" -ForegroundColor Green
Write-Host "(You can get it from: https://aistudio.google.com/apikey)" -ForegroundColor Gray
Write-Host ""
$apiKey = Read-Host "API Key" -AsSecureString
$plainKey = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($apiKey))

if ([string]::IsNullOrWhiteSpace($plainKey)) {
    Write-Host "API Key cannot be empty!" -ForegroundColor Red
    exit
}

# Update .env.local
Set-Content -Path .env.local -Value "GEMINI_API_KEY=$plainKey"

Write-Host ""
Write-Host "✓ API Key updated successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. If the server is running, stop it (Ctrl+C)" -ForegroundColor Yellow
Write-Host "2. Restart with: npm run dev" -ForegroundColor Yellow
Write-Host "3. Open: http://localhost:3000" -ForegroundColor Yellow
Write-Host ""

