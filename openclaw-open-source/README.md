# OpenClaw Configuration

My OpenClaw AI agent configuration - open sourced for reference and collaboration.

## ⚠️ Security Notice

**NEVER commit real API keys, tokens, or passwords!**

This repository contains template configurations. Copy templates and add your own credentials:

```bash
# Copy templates to your actual configs
cp providers/deepseek_TEMPLATE.json providers/deepseek.json
cp providers/bailian_TEMPLATE.json providers/bailian.json
# Edit files with YOUR API keys
```

## 📁 Structure

```
openclaw/
├── .gitignore           # Ignore sensitive files
├── config/
│   └── openclaw_TEMPLATE.json
├── providers/
│   ├── deepseek_TEMPLATE.json
│   └── bailian_TEMPLATE.json
├── agents/
│   └── main/
│       └── agent_TEMPLATE.json
└── docs/
    └── SKILL.md
```

## 🚀 Quick Setup

1. **Clone this repo**
2. **Copy templates:**
   ```bash
   cp providers/*_TEMPLATE.json providers/*.json
   ```
3. **Add your API keys:**
   ```bash
   # Edit providers/deepseek.json
   # Edit providers/bailian.json
   ```
4. **Configure OpenClaw:**
   ```bash
   openclaw configure
   ```

## 🤖 Agents

### Main Agent
- **Model:** DeepSeek Chat
- **Description:** Your agent description
- **Capabilities:** [List capabilities]

## 📚 Documentation

See `docs/` for skill documentation and guides.

## 🔒 Security Best Practices

- ✅ Use environment variables for API keys
- ✅ Rotate keys regularly
- ✅ Use read-only keys when possible
- ❌ Never commit real credentials
- ❌ Don't share tokens in chat

## 📝 License

MIT - Feel free to use and modify!

## 🙏 Credits

- [OpenClaw](https://github.com/anomalyco/opencode) - The AI agent framework
- [DeepSeek](https://deepseek.com) - LLM API
