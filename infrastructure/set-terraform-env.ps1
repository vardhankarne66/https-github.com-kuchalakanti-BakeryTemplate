$env:ARM_CLIENT_ID = "YOUR_CLIENT_ID"
$env:ARM_TENANT_ID = "YOUR_TENANT_ID"
$env:ARM_SUBSCRIPTION_ID = "YOUR_SUBSCRIPTION_ID"

$secret = Read-Host "Enter service principal secret" -AsSecureString
$env:ARM_CLIENT_SECRET = [System.Net.NetworkCredential]::new("", $secret).Password

Write-Host "Terraform authentication variables configured."