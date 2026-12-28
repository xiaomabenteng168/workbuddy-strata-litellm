# 🚀 快速使用指南

## ✅ 当前状态

**所有服务已正常运行！**

- ✅ Strata 引擎：运行中（端口 47831）
- ✅ LiteLLM Proxy: 运行中（端口 4000）
- ✅ WorkBuddy 配置：已更新

## 📝 日常使用

### 启动服务

如果 LiteLLM Proxy 未运行，使用以下任一方法启动：

**方法 1: 双击批处理文件**
\\\
D:\StrataModels\start-litellm-proxy.bat
\\\

**方法 2: PowerShell 脚本**
\\\powershell
# 以管理员身份运行 PowerShell
cd D:\StrataModels
.\start-litellm-proxy.ps1
\\\

**方法 3: 手动命令**
\\\powershell
\ = "D:\StrataModels\litellm-config.yaml"
& "C:\Users\Administrator\AppData\Local\Programs\Python\Python313\Scripts\litellm.exe" 
    --config \ 
    --host 127.0.0.1 
    --port 4000
\\\

### 验证服务

\\\powershell
# 检查端口
Get-NetTCPConnection -LocalPort 4000

# 测试 API
\ = @{
    "Authorization" = "Bearer sk-strata-bridge-2026"
}

Invoke-RestMethod -Uri "http://127.0.0.1:4000/v1/models" 
    -Headers \
\\\

### 停止服务

在运行 LiteLLM 的窗口按 \Ctrl+C\，或：

\\\powershell
# 查找进程
Get-NetTCPConnection -LocalPort 4000 | Select-Object OwningProcess

# 停止进程（替换 PID）
Stop-Process -Id <PID>
\\\

## 🔧 配置信息

### LiteLLM Proxy

- **配置文件**: \D:\StrataModels\litellm-config.yaml\
- **监听地址**: \http://127.0.0.1:4000\
- **API Key**: \sk-strata-bridge-2026\
- **可用模型**: 
  - \qwen4-35b-a3b-ud-q4_k_xl\
  - \qwen-local\ (别名)

### WorkBuddy

- **配置文件**: \C:\Users\Administrator\.workbuddy\local-models\state.json\
- **API URL**: \http://127.0.0.1:4000/v1\
- **API Key**: \sk-strata-bridge-2026\

### Strata 引擎

- **后端地址**: \http://127.0.0.1:47831/v1\
- **API Key**: \123456789\
- **模型**: \qwen4-35b-a3b-ud-q4_k_xl\

## 📊 API 使用示例

### 获取模型列表

\\\powershell
\ = @{
    "Authorization" = "Bearer sk-strata-bridge-2026"
}

Invoke-RestMethod -Uri "http://127.0.0.1:4000/v1/models" 
    -Headers \
\\\

### 聊天完成

\\\powershell
\ = @{
    model = "qwen4-35b-a3b-ud-q4_k_xl"
    messages = @(
        @{
            role = "user"
            content = "你好，世界！"
        }
    )
    max_tokens = 100
} | ConvertTo-Json -Depth 10

\ = @{
    "Authorization" = "Bearer sk-strata-bridge-2026"
    "Content-Type" = "application/json"
}

Invoke-RestMethod -Uri "http://127.0.0.1:4000/v1/chat/completions" 
    -Method Post 
    -Headers \ 
    -Body \
\\\

## 🛠️ 故障排除

### 问题：LiteLLM Proxy 无法启动

**检查清单**:
1. ✓ 端口 4000 未被占用
2. ✓ 配置文件存在且格式正确
3. ✓ Python 和 LiteLLM 已安装
4. ✓ Strata 引擎正在运行

**诊断命令**:
\\\powershell
# 检查端口
Get-NetTCPConnection -LocalPort 4000

# 检查进程
Get-Process litellm

# 查看错误日志
& "C:\Users\Administrator\AppData\Local\Programs\Python\Python313\Scripts\litellm.exe" 
    --config D:\StrataModels\litellm-config.yaml 2>&1
\\\

### 问题：API 返回空响应

**检查清单**:
1. ✓ Strata 引擎正在运行
2. ✓ 模型已加载
3. ✓ 参数兼容（LiteLLM 会自动处理）

**诊断命令**:
\\\powershell
# 直接测试 Strata
\ = @{
    "Authorization" = "Bearer 123456789"
}

Invoke-RestMethod -Uri "http://127.0.0.1:47831/v1/models" 
    -Headers \
\\\

### 问题：WorkBuddy 连接失败

**检查清单**:
1. ✓ LiteLLM Proxy 正在运行（端口 4000）
2. ✓ WorkBuddy 配置正确
3. ✓ API Key 匹配

**诊断命令**:
\\\powershell
# 检查 WorkBuddy 配置
Get-Content "C:\Users\Administrator\.workbuddy\local-models\state.json" | ConvertFrom-Json | 
    Select-Object -ExpandProperty models | 
    Select-Object -ExpandProperty qwen4-35b-a3b-ud-q4_k_xl
\\\

## 📚 相关文件

| 文件 | 路径 | 说明 |
|------|------|------|
| LiteLLM 配置 | \D:\StrataModels\litellm-config.yaml\ | Proxy 配置文件 |
| 启动脚本 (BAT) | \D:\StrataModels\start-litellm-proxy.bat\ | Windows 批处理启动 |
| 启动脚本 (PS1) | \D:\StrataModels\start-litellm-proxy.ps1\ | PowerShell 启动 |
| WorkBuddy 配置 | \C:\Users\Administrator\.workbuddy\local-models\state.json\ | WorkBuddy 配置文件 |
| 集成文档 | \D:\StrataModels\WorkBuddy-Strata-LiteLLM-Integration.md\ | 完整解决方案文档 |

## 🎯 优势特点

1. **透明兼容**: WorkBuddy 无需修改代码
2. **自动参数处理**: LiteLLM 自动丢弃不兼容参数
3. **灵活扩展**: 可以轻松添加更多模型或后端
4. **本地安全**: 仅监听本地回环地址
5. **错误恢复**: 自动重试和错误处理

## 💡 提示

- LiteLLM Proxy 会在控制台显示详细的日志信息
- 可以使用 \qwen-local\ 作为短名称别名
- 配置文件修改后需要重启 LiteLLM Proxy
- 建议将启动脚本添加到开机启动（如果需要）

---

**最后更新**: 2026-12-28  
**状态**: ✅ 所有服务正常运行
