# --- fix ime ---
function fixime {
    Write-Host "--- 正在尝试深度修复输入法与快捷键 ---" -ForegroundColor Cyan

    # 1. 强制结束相关进程
    $targets = @("ctfmon", "TextInputHost")
    foreach ($proc in $targets) {
        Write-Host "正在停止 $proc..." -ForegroundColor Yellow
        Stop-Process -Name $proc -Force -ErrorAction SilentlyContinue
    }

    # 2. 适当延长等待时间，确保进程完全释放
    Start-Sleep -Milliseconds 500

    # 3. 重新启动 ctfmon
    # 使用 Windows 目录下的绝对路径更稳妥
    $ctfmonPath = "$env:windir\System32\ctfmon.exe"
    if (Test-Path $ctfmonPath) {
        Start-Process $ctfmonPath
        Write-Host "ctfmon 已重新启动" -ForegroundColor Green
    }

    # 4. 关键：重启资源管理器（解决 UI 弹不出、快捷键无响应的绝招）
    # 注意：这会导致任务栏闪烁一下
    Write-Host "正在重置资源管理器以刷新快捷键..." -ForegroundColor Yellow
    Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue

    Write-Host "完成！请尝试 Win+Space。" -ForegroundColor Green
    Write-Host "提示：如果依然无效，请检查是否安装了占用该键位的翻译或词典软件。" -ForegroundColor DarkGray
}