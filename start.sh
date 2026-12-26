#!/bin/bash
mkdir -p ~/.openclaw/workspace/skills
cp -r /app/skills-custom/* ~/.openclaw/workspace/skills/ 2>/dev/null || true

# AGENTS.md sirf pehli dafa add ho
[ -f ~/.openclaw/.agents-added ] || { cat /app/config/AGENTS.md >> ~/.openclaw/workspace/AGENTS.md && touch ~/.openclaw/.agents-added; } || true

# Z.ai plugin
[ -f ~/.openclaw/.zai-installed ] || { openclaw plugins install @openclaw/zai-provider && touch ~/.openclaw/.zai-installed; } || true

# Telegram
openclaw config set channels.telegram.enabled true --strict-json || true
if [ -n "$TELEGRAM_OWNER_ID" ]; then
  openclaw config set channels.telegram.allowFrom "[\"$TELEGRAM_OWNER_ID\"]" --strict-json || true
  openclaw config set channels.telegram.dmPolicy allowlist || true
  openclaw config set commands.ownerAllowFrom "[\"telegram:$TELEGRAM_OWNER_ID\"]" --strict-json || true
fi

# Model ko list mein add karke set karein
openclaw config set models.providers.zai '{"baseUrl":"https://api.z.ai/api/paas/v4","api":"openai-completions","models":[{"id":"glm-4.5-flash","name":"GLM 4.5 Flash"}]}' --strict-json || true
openclaw models set zai/glm-4.5-flash || true

openclaw config set gateway.mode local || true

# Web band hai, is liye sirf andar se access
exec openclaw gateway --bind loopback --port "${PORT:-8080}" --allow-unconfigured
