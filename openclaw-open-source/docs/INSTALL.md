# Installation Guide

## Prerequisites

- OpenClaw installed (`npm install -g openclaw`)
- API keys for providers (DeepSeek, Bailian, etc.)

## Quick Start

### 1. Clone or Download

```bash
git clone https://github.com/YOUR_USERNAME/openclaw-config.git
cd openclaw-config
```

### 2. Setup Providers

```bash
# Copy templates
cp providers/*_TEMPLATE.json providers/

# Edit with your keys
nano providers/deepseek.json
nano providers/bailian.json
```

### 3. Configure OpenClaw

```bash
# Link to OpenClaw
mkdir -p ~/.openclaw/providers/
cp providers/*.json ~/.openclaw/providers/

# Update main config
cp config/openclaw_TEMPLATE.json ~/.openclaw/openclaw.json
```

### 4. Restart OpenClaw

```bash
openclaw restart
```

## Provider Setup

### DeepSeek
1. Get API key from https://platform.deepseek.com
2. Copy `providers/deepseek_TEMPLATE.json`
3. Replace `YOUR_DEEPSEEK_API_KEY_HERE` with real key

### Alibaba Bailian (Qwen)
1. Get API key from https://bailian.console.aliyun.com
2. Copy `providers/bailian_TEMPLATE.json`
3. Replace keys

## Verification

```bash
# Test API connection
curl https://api.deepseek.com/models \
  -H "Authorization: Bearer YOUR_API_KEY"
```
