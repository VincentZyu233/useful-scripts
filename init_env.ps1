<#
.SYNOPSIS
    Vincent's One-Click Env Setup
    用于一键将所有开发缓存流放到 E 盘，工具链指向 D 盘。
#>

$Config = @{
    # 描述 = @(变量名, 目标路径)
    "NuGet Cache" = @("NUGET_PACKAGES", "E:\cache\dotnet")
    "Cargo Home"  = @("CARGO_HOME", "E:\cache\rust\.cargo")
    "Go Cache"    = @("GOCACHE", "E:\cache\go")
    "Go Mod"      = @("GOMODCACHE", "E:\cache\go\mod")
    "UV Cache"    = @("UV_CACHE_DIR", "E:\cache\uv")
    "Pip Cache"   = @("PIP_CACHE", "E:\cache\pip")
    "Yarn Cache"  = @("YARN_CACHE_FOLDER", "E:\cache\yarn")
    "Gradle Home" = @("GRADLE_USER_HOME", "E:\cache\gradle")
}

foreach ($desc in $Config.Keys) {
    $var = $Config[$desc][0]
    $path = $Config[$desc][1]
    
    # 1. 自动创建目录
    if (!(Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
        Write-Host "Created: $path" -ForegroundColor Gray
    }
    
    # 2. 永久设置用户环境变量
    [System.Environment]::SetEnvironmentVariable($var, $path, "User")
    Write-Host "[OK] $desc -> $path" -ForegroundColor Green
}

Write-Host "`n环境变量已设为永久。请重启终端生效。" -ForegroundColor Cyan