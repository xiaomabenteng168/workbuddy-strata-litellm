# LiteLLM Proxy 启动脚本 (PowerShell 版本)
# WorkBuddy + Strata 桥接服务

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  LiteLLM Proxy 启动脚本" -ForegroundColor Cyan
Write-Host "  WorkBuddy + Strata 桥接服务" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 设置环境变量
$env:LITELLM_CONFIG = "D:\StrataModels\litellm-config.yaml"

# 检查是否已经运行
$portInUse = Get-NetTCPConnection -LocalPort 4000 -ErrorAction SilentlyContinue
if ($portInUse) {
    Write-Host "[警告] 端口 4000 已被占用" -ForegroundColor Yellow
    Write-Host "LiteLLM Proxy 可能已经在运行" -ForegroundColor Yellow
    Write-Host ""
    
    $ownerPid = $portInUse.OwningProcess
    $ownerProc = Get-Process -Id $ownerPid -ErrorAction SilentlyContinue
    if ($ownerProc) {
        Write-Host "占用进程：$($ownerProc.ProcessName) (PID: $ownerPid)"
    }
    
    exit 1
}

# 启动 LiteLLM Proxy
Write-Host "正在启动 LiteLLM Proxy..." -ForegroundColor Green
Write-Host "配置文件：$env:LITELLM_CONFIG"
Write-Host "监听地址：http://127.0.0.1:4000"
Write-Host ""

$liteExe = "C:\Users\Administrator\AppData\Local\Programs\Python\Python313\Scripts\litellm.exe"

if (-not (Test-Path $liteExe)) {
    Write-Host "[错误] 找不到 LiteLLM 可执行文件" -ForegroundColor Red
    exit 1
}

# 启动进程
$process = Start-Process -FilePath $liteExe `
    -ArgumentList "--config", $env:LITELLM_CONFIG, "--host", "127.0.0.1", "--port", "4000" `
    -PassThru `
    -WindowStyle Normal

Write-Host "✅ 进程已启动 (PID: $($process.Id))" -ForegroundColor Green
Write-Host ""
Write-Host "按 Ctrl+C 停止服务" -ForegroundColor Yellow
Write-Host ""

# 等待进程退出
Wait-Process -Id $process.Id
