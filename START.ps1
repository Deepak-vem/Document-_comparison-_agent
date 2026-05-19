#!/usr/bin/env pwsh

<#
.SYNOPSIS
    Start Document Comparison Application (Simplified)
.DESCRIPTION
    Starts Python backend with local file storage
#>

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  Document Comparison Application" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$pythonExe = Join-Path $PSScriptRoot ".venv311\Scripts\python.exe"
if (-not (Test-Path $pythonExe)) {
    $pythonExe = "python"
}

# Clean up existing processes
Write-Host "Cleaning up existing processes..." -ForegroundColor Yellow
Get-NetTCPConnection -LocalPort 5000,8000 -ErrorAction SilentlyContinue | ForEach-Object {
    Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue
}
Start-Sleep -Seconds 2

# Change to python-backend directory
$backendPath = Join-Path $PSScriptRoot "python-backend"
Set-Location $backendPath

# Initialize database
Write-Host "`nInitializing database..." -ForegroundColor Cyan
& $pythonExe -c "from app.database import init_database; init_database(); print('  Database ready!')"

# Start Python Backend in new window
Write-Host "`nStarting Python Backend..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", @"
`$host.UI.RawUI.WindowTitle = 'Python Backend';
Write-Host '========================================' -ForegroundColor Green;
Write-Host '  Python Backend' -ForegroundColor Green;
Write-Host '========================================' -ForegroundColor Green;
Write-Host '';
Write-Host 'Port: 5000' -ForegroundColor Yellow;
Write-Host 'Web UI: http://localhost:5000' -ForegroundColor Cyan;
Write-Host 'API Docs: http://localhost:5000/docs' -ForegroundColor Cyan;
Write-Host '';
Write-Host 'Press Ctrl+C to stop' -ForegroundColor Gray;
Write-Host '';
& '$pythonExe' main.py
"@

Write-Host "   Waiting for backend to start..." -ForegroundColor Gray
Start-Sleep -Seconds 8

# Verify backend is running
$backendRunning = $null -ne (Get-NetTCPConnection -LocalPort 5000 -ErrorAction SilentlyContinue)
if ($backendRunning) {
    Write-Host "   Backend: " -NoNewline
    Write-Host "RUNNING" -ForegroundColor Green
} else {
    Write-Host "   Backend: " -NoNewline
    Write-Host "FAILED TO START" -ForegroundColor Red
    Write-Host "   Check the Python Backend window for errors" -ForegroundColor Yellow
    exit 1
}

# Test health endpoint
Write-Host "`nTesting application..." -ForegroundColor Cyan
try {
    $response = Invoke-WebRequest -Uri "http://localhost:5000/health" -UseBasicParsing
    if ($response.StatusCode -eq 200) {
        Write-Host "   Health Check: " -NoNewline
        Write-Host "PASSED" -ForegroundColor Green
    }
} catch {
    Write-Host "   Health Check: " -NoNewline
    Write-Host "FAILED" -ForegroundColor Red
}

# Success message
Write-Host "`n========================================" -ForegroundColor Green
Write-Host "  APPLICATION READY!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`nAccess Points:" -ForegroundColor Cyan
Write-Host "   Web UI:      " -NoNewline
Write-Host "http://localhost:5000" -ForegroundColor Yellow
Write-Host "   API Docs:    " -NoNewline
Write-Host "http://localhost:5000/docs" -ForegroundColor Yellow
Write-Host "`nServices Running:" -ForegroundColor Cyan
Write-Host "   - Python Backend (Port 5000)" -ForegroundColor White
Write-Host "   - Local File Storage" -ForegroundColor White
Write-Host "`nTo stop: Close the service window or press Ctrl+C" -ForegroundColor Gray
Write-Host ""
