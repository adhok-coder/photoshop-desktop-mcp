# Create Demo Document with Text Layer in Active Photoshop
try {
    Write-Host "Connecting to active Photoshop instance..."
    $app = New-Object -ComObject "Photoshop.Application"
    $app.Visible = $true

    # Create 1080x1080 canvas at 72 DPI (RGB mode = 2, White fill = 1)
    $doc = $app.Documents.Add(1080, 1080, 72, "Photoshop MCP Test Canvas")

    # Add a Text Layer
    $layer = $doc.ArtLayers.Add()
    $layer.Kind = 2 # TextLayer
    $text = $layer.TextItem
    $text.Contents = "Hello from Photoshop MCP!"
    $text.Size = 42
    $text.Position = @(150, 540)

    Write-Host "SUCCESS: Created test canvas with text layer!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
}
