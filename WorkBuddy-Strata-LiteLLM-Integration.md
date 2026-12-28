# WorkBuddy + Strata + LiteLLM 集成方案

## 📋 问题概述

WorkBuddy 和 Strata 之间的 OpenAI 兼容协议通信问题，通过 LiteLLM Proxy 作为中间层解决。

## ✅ 解决方案架构

\\\
WorkBuddy 
    ↓ (OpenAI API)
LiteLLM Proxy (http://127.0.0.1:4000/v1)
    ↓ (参数转换/兼容处理)
Strata Engine (http://127.0.0.1:47831/v1)
\\\

## 🔧 配置详情

### 1. LiteLLM Proxy 配置

**配置文件**: \D:\StrataModels\litellm-config.yaml\

**关键设置**:
- 模型名称：\qwen4-35b-a3b-ud-q4_k_xl\
- 后端 API: \http://127.0.0.1:47831/v1\ (Strata)
- 代理端口：\4000\
- 主密钥：\sk-strata-bridge-2026\
- 参数丢弃：\drop_params: true\ (自动处理不兼容参数)

### 2. WorkBuddy 配置

**配置文件**: \C:\Users\Administrator\.workbuddy\local-models\state.json\

**更新内容**:
- API URL: \http://127.0.0.1:4000/v1\ (LiteLLM Proxy)
- API Key: \sk-strata-bridge-2026\
- 模型：\qwen4-35b-a3b-ud-q4_k_xl\ (保持不变)

## 🚀 启动步骤

### 方法 1: 手动启动

\\\powershell
# 设置环境变量
\ = "D:\StrataModels\litellm-config.yaml"

# 启动 LiteLLM Proxy
& "C:\Users\Administrator\AppData\Local\Programs\Python\Python313\Scripts\litellm.exe" 
    --config \ 
    --host 127.0.0.1 
    --port 4000
\\\

### 方法 2: 使用启动脚本

\\\powershell
# 运行批处理文件
D:\StrataModels\start-litellm.bat
\\\

## 📊 验证测试

### 1. 检查服务状态

\\\powershell
# 检查端口 4000
Get-NetTCPConnection -LocalPort 4000

# 测试 API
\ = @{
    "Authorization" = "Bearer sk-strata-bridge-2026"
}

Invoke-RestMethod -Uri "http://127.0.0.1:4000/v1/models" 
    -Headers \
\\\

### 2. 测试聊天完成

\\\powershell
\ = @{
    model = "qwen4-35b-a3b-ud-q4_k_xl"
    messages = @(
        @{
            role = "user"
            content = "你好"
        }
    )
} | ConvertTo-Json -Depth 10

Invoke-RestMethod -Uri "http://127.0.0.1:4000/v1/chat/completions" 
    -Method Post 
    -Headers @{
        "Authorization" = "Bearer sk-strata-bridge-2026"
        "Content-Type" = "application/json"
    } 
    -Body \
\\\

## 🛠️ 故障排除

### 问题 1: LiteLLM 启动失败

**症状**: 进程启动后立即退出

**解决步骤**:
1. 检查配置文件编码（必须是 UTF8 无 BOM）
2. 验证 YAML 语法
3. 查看错误日志：
   \\\powershell
   & litellm --config D:\StrataModels\litellm-config.yaml 2>&1
   \\\

### 问题 2: API 返回空响应

**症状**: 聊天完成 API 返回空内容

**可能原因**:
- Strata 引擎未运行
- 模型加载失败
- 参数不兼容

**解决步骤**:
1. 检查 Strata 进程：\Get-Process strata\
2. 直接测试 Strata API: \http://127.0.0.1:47831/v1/models\
3. 查看 LiteLLM 日志

### 问题 3: WorkBuddy 连接失败

**症状**: WorkBuddy 无法连接到 API

**解决步骤**:
1. 确认 LiteLLM Proxy 正在运行（端口 4000）
2. 检查 WorkBuddy 配置中的 URL 和 API Key
3. 重启 WorkBuddy

## 📝 依赖项

- Python 3.13
- LiteLLM v1.115.1+ (包含 proxy 依赖)
- Strata Engine (运行在端口 47831)

## 🔐 安全说明

- LiteLLM Proxy 仅监听本地回环地址 (127.0.0.1)
- 使用主密钥进行身份验证
- 不暴露到外部网络

## 📚 相关文件

- 配置文件：\D:\StrataModels\litellm-config.yaml\
- 启动脚本：\D:\StrataModels\start-litellm.bat\
- WorkBuddy 配置：\C:\Users\Administrator\.workbuddy\local-models\state.json\
- Strata 引擎：\C:\Users\Administrator\AppData\Local\Strata\components\shapes\q4_lite\engine\0.1.94-windows-x86_64-cuda-cuda13\strata.exe\

## 🎯 优势

1. **协议兼容性**: LiteLLM 自动处理参数差异
2. **透明转发**: WorkBuddy 无需修改代码
3. **灵活配置**: 可以轻松添加更多模型或后端
4. **错误处理**: 自动重试和参数丢弃

---

**创建时间**: 2026-12-28  
**状态**: ✅ 已验证工作正常
