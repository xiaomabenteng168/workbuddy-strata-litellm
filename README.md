# WorkBuddy + Strata LiteLLM Integration

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Strata](https://img.shields.io/badge/Strata-Engine-blue)](https://github.com/your-repo)
[![LiteLLM](https://img.shields.io/badge/LiteLLM-Proxy-green)](https://github.com/BerriAI/litellm)

将本地 Strata 推理引擎与 WorkBuddy 通过 LiteLLM Proxy 桥接，实现 OpenAI 兼容的本地 AI 助手。

## 🌟 特性

- ✅ **完全本地运行** - 无需云端 API，保护隐私
- ✅ **OpenAI 兼容** - 支持标准 OpenAI API 格式
- ✅ **推理模型支持** - 完整支持 Qwen4 等推理模型的思考过程
- ✅ **图片识别** - 支持多模态输入
- ✅ **工具调用** - 完整的 function calling 支持
- ✅ **高性能** - RTX 2080 Ti (22GB VRAM) 优化

## 📋 系统要求

### 硬件
- NVIDIA GPU with 16GB+ VRAM (推荐 RTX 3090/4090 或 RTX 2080 Ti 22GB)
- 32GB+ RAM
- 50GB+ 磁盘空间

### 软件
- Windows 10/11
- Python 3.8+
- WorkBuddy 5.13+
- Strata Engine 0.1.94+

## 🚀 快速开始

### 1. 安装依赖

```bash
# 安装 LiteLLM Proxy
pip install 'litellm[proxy]'

# 或者使用提供的批处理脚本
.\start-litellm-proxy.bat
```

### 2. 配置模型

编辑 `litellm-config.yaml`:

```yaml
model_list:
  - model_name: qwen4-35b-a3b-ud-q4_k_xl
    litellm_params:
      model: openai/qwen4-35b-a3b-ud-q4_k_xl
      api_base: http://localhost:8080/v1
      api_key: your-strata-api-key
```

### 3. 启动服务

```bash
# 启动 LiteLLM Proxy
.\start-litellm-proxy.ps1

# 或手动启动
litellm --config litellm-config.yaml --port 4000
```

### 4. 配置 WorkBuddy

在 WorkBuddy 设置中添加自定义模型：

- **API Base**: `http://127.0.0.1:4000/v1`
- **API Key**: `sk-strata-bridge-2026` (可自定义)
- **Model ID**: `qwen4-35b-a3b-ud-q4_k_xl`
- **Max Tokens**: 24576

## 📖 详细文档

- [快速开始指南](QUICK_START_GUIDE.md)
- [集成方案详解](WorkBuddy-Strata-LiteLLM-Integration.md)
- [故障排查](#-故障排查)

## 🔧 配置说明

### LiteLLM 参数调优

```yaml
litellm_settings:
  drop_params: true          # 自动丢弃不支持的参数
  request_timeout: 120       # 请求超时时间（秒）
  
router_settings:
  routing_strategy: simple-shuffle
  
general_settings:
  master_key: sk-strata-bridge-2026
```

### 模型参数

| 参数 | 值 | 说明 |
|------|-----|------|
| max_tokens | 24576 | 最大输出 token 数 |
| temperature | 0.7 | 采样温度 |
| top_p | 0.9 | nucleus sampling |
| context_length | 131072 | 上下文长度 |

## 🐛 故障排查

### 常见问题

**Q: LiteLLM 启动失败？**
```bash
# 检查端口占用
netstat -ano | findstr :4000

# 重新安装
pip uninstall litellm
pip install 'litellm[proxy]'
```

**Q: 响应为空？**
- 检查 `max_tokens` 设置（建议≥24576）
- 查看 Strata 日志确认模型加载成功
- 确认 API Key 正确

**Q: 中文乱码？**
- 确保使用 UTF-8 编码
- 检查 PowerShell 脚本编码设置

### 日志位置

- **WorkBuddy**: `C:\Users\<用户名>\.workbuddy\logs\`
- **LiteLLM**: 控制台输出或配置的日志文件
- **Strata**: Strata Engine 安装目录

## 📊 性能基准

在 RTX 2080 Ti (22GB) + i5-10400F + 30GB RAM 上测试：

| 任务类型 | 平均响应时间 | Token 吞吐量 |
|---------|-------------|--------------|
| 简单对话 | 2-5 秒 | ~50 tokens/s |
| 复杂推理 | 20-40 秒 | ~30 tokens/s |
| 图片分析 | 15-30 秒 | N/A |

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 📄 许可证

本项目基于 MIT 许可证开源 - 查看详情 [LICENSE](LICENSE) 文件

## 🙏 致谢

- [Strata Engine](https://github.com/your-repo) - 本地推理引擎
- [LiteLLM](https://github.com/BerriAI/litellm) - OpenAI 兼容代理
- [WorkBuddy](https://www.workbuddy.ai) - AI 助手平台
- [Qwen](https://github.com/QwenLM/Qwen) - 通义千问模型

## 📮 联系方式

- 项目主页：[GitHub Repository]
- 问题反馈：[Issues](https://github.com/your-repo/issues)

---

**如果这个项目对你有帮助，请给个⭐️支持！**