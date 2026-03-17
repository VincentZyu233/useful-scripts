function pp {
    $Env:HTTP_PROXY = "http://127.0.0.1:7890"
    $Env:HTTPS_PROXY = "http://127.0.0.1:7890"
    Invoke-WebRequest -Uri "https://www.google.com" -Method Head
}
