#!/bin/bash
mkdir -p ~/.openclaw/workspace/skills
cp -r /app/skills-custom/* ~/.openclaw/workspace/skills/ 2>/dev/null || true
# AGENTS.md sirf pehli dafa add ho
[ -f ~/.openclaw/.agents-added ] || { cat /app/config/AGENTS.md >> ~/.openclaw/workspace/AGENTS.md && touch ~/.openclaw/.agents-added; } || true
openclaw skills install track17 || true
openclaw plugins install @openclaw/zai-provider || true
openclaw plugins install @openclaw/groq-provider || true
openclaw config set channels.telegram.enabled true --strict-json || true
# Owner ko pairing ke baghair allow karein (ID Railway variable se)
if [ -n "$TELEGRAM_OWNER_ID" ]; then
  openclaw config set channels.telegram.allowFrom "[\"$TELEGRAM_OWNER_ID\"]" --strict-json || true
  openclaw config set channels.telegram.dmPolicy allowlist || true
fi
openclaw models set zai/glm-4.5-flash || true
openclaw models set-image groq/qwen/qwen3.8-27b || true
openclaw config set gateway.mode local || true
openclaw config set gateway.controlUi.allowedOrigins "[\"https://${RAILWAY_PUBLIC_DOMAIN}\"]" --strict-json || true
openclaw config set gateway.trustedProxies '["100.64.0.0/10"]' --strict-json || true
exec openclaw gateway --bind lan --port "${PORT:-8080}" --allow-unconfigured
