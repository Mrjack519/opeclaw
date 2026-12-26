#!/bin/bash
mkdir -p ~/.openclaw/workspace/skills
cp -r /app/skills-custom/* ~/.openclaw/workspace/skills/ 2>/dev/null || true

# AGENTS.md sirf pehli dafa add ho
[ -f ~/.openclaw/.agents-added ] || { cat /app/config/AGENTS.md >> ~/.openclaw/workspace/AGENTS.md && touch ~/.openclaw/.agents-added; } || true

# Z.ai plugin sirf pehli dafa install ho
[ -f ~/.openclaw/.zai-installed ] || { openclaw plugins install @openclaw/zai-provider && touch ~/.openclaw/.zai-installed; } || true

openclaw config set channels.telegram.enabled true --strict-json || true

# Sirf owner ko ijazat
if [ -n "$TELEGRAM_OWNER_ID" ]; then
  openclaw config set channels.telegram.allowFrom "[\"$TELEGRAM_OWNER_ID\"]" --strict-json || true
  openclaw config set channels.telegram.dmPolicy allowlist || true
  openclaw config set commands.ownerAllowFrom "[\"telegram:$TELEGRAM_OWNER_ID\"]" --strict-json || true
fi

openclaw models set "${OPENCLAW_MODEL:-zai/glm-4.7-flash}" || true

openclaw config set gateway.mode local || true
openclaw config set gateway.controlUi.allowedOrigins "[\"https://${RAILWAY_PUBLIC_DOMAIN}\"]" --strict-json || true
openclaw config set gateway.trustedProxies '["100.64.0.0/10"]' --strict-json || true

exec openclaw gateway --bind lan --port "${PORT:-8080}" --allow-unconfigured
