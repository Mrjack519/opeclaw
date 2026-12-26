#!/bin/bash
mkdir -p ~/.openclaw/workspace/skills
cp -r /app/skills-custom/* ~/.openclaw/workspace/skills/ 2>/dev/null || true
# AGENTS.md sirf pehli dafa add ho
[ -f ~/.openclaw/.agents-added ] || { cat /app/config/AGENTS.md >> ~/.openclaw/workspace/AGENTS.md && touch ~/.openclaw/.agents-added; } || true
openclaw skills install clawpify --acknowledge-clawhub-risk || true
openclaw skills install solo-review --acknowledge-clawhub-risk || true
openclaw skills install track17 || true
openclaw config set agents.defaults.model '{"primary":"zai/glm-4.5-flash"}' --strict-json --merge || true
openclaw models set-image groq/qwen/qwen3.8-27b || true
openclaw config set messages.tts '{"auto":"inbound","provider":"elevenlabs","providers":{"elevenlabs":{"apiKey":"${ELEVENLABS_API_KEY}","speakerVoiceId":"pNInz6obpgDQGcFmaJgB","modelId":"eleven_multilingual_v2"}}}' --strict-json --merge || true
openclaw config set gateway.mode local || true
openclaw config set gateway.controlUi.allowedOrigins "[\"https://${RAILWAY_PUBLIC_DOMAIN}\"]" --strict-json || true
openclaw config set gateway.trustedProxies '["100.64.0.0/10"]' --strict-json || true
exec openclaw gateway --bind lan --port "${PORT:-8080}" --allow-unconfigured
