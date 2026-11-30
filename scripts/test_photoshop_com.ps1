# Test Photoshop COM Interface Connectivity
try {
    Write-Host "Connecting to Photoshop via COM..."
    $app = New-Object -ComObject "Photoshop.Application"
    Write-Host "SUCCESS: Photoshop is responsive!" -ForegroundColor Green
    Write-Host "Version: $($app.Version)"
    Write-Host "Application Name: $($app.Name)"
} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
}
