# ---------------------------
# CarbonShift Quick Test Script
# ---------------------------

# --- 1. Register User ---
$registerBody = @{
    email = "testuser@example.com"
    password = "123456"
} | ConvertTo-Json

try {
    $registerResponse = Invoke-RestMethod -Uri "http://127.0.0.1:4000/api/auth/register" `
        -Method Post `
        -ContentType "application/json" `
        -Body $registerBody
    Write-Output "User registered successfully!"
} catch {
    Write-Output "Registration failed (user might already exist)."
}

# --- 2. Login User ---
$loginBody = @{
    email = "testuser@example.com"
    password = "123456"
} | ConvertTo-Json

$loginResponse = Invoke-RestMethod -Uri "http://127.0.0.1:4000/api/auth/login" `
    -Method Post `
    -ContentType "application/json" `
    -Body $loginBody

$token = $loginResponse.token
Write-Output "JWT Token acquired: $token"

# --- 3. Check Wallet Balance ---
$walletResponse = Invoke-RestMethod -Uri "http://127.0.0.1:4000/api/wallet" `
    -Method Get `
    -Headers @{ Authorization = "Bearer $token" }

Write-Output "Wallet balance: $($walletResponse.balance_cst) CST"

# --- 4. Create a Trip ---
$tripBody = @{
    start_ts = "2025-09-12T10:00:00Z"
    end_ts = "2025-09-12T11:00:00Z"
    distance_m = 5000
    avg_speed_kmh = 50
    raw_trace = @()  # empty array for demo
} | ConvertTo-Json

$tripResponse = Invoke-RestMethod -Uri "http://127.0.0.1:4000/api/trips" `
    -Method Post `
    -ContentType "application/json" `
    -Headers @{ Authorization = "Bearer $token" } `
    -Body $tripBody

Write-Output "Trip created:"
$tripResponse.trip
