#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/agents"
AGENTE="$AGENTS_DIR/tioedit.md"

echo "Tio Edit: instalando o agente."

mkdir -p "$AGENTS_DIR"

if [ -f "$AGENTE" ]; then
  BKP="$AGENTE.bak.$(date +%Y%m%d%H%M%S)"
  cp "$AGENTE" "$BKP"
  echo "Cópia do agente que já existia: $BKP"
fi

cp "$REPO_DIR/opencode/agents/tioedit.md" "$AGENTE"
echo "Agente instalado em $AGENTE"

tem() { command -v "$1" >/dev/null 2>&1; }
ok() { printf '  ok     %s\n' "$1"; }
falta() { printf '  falta  %s\n' "$1"; }

echo
echo "Conferindo o que o agente usa:"

if tem python3; then ok "python3"; else falta "python3"; fi
if tem ffmpeg; then ok "ffmpeg"; else falta "ffmpeg"; fi
if tem uv; then ok "uv"; else falta "uv (curl -LsSf https://astral.sh/uv/install.sh | sh)"; fi

NODE_OK=0
if tem node; then
  if [ "$(node -p 'Number(process.versions.node.split(".")[0])')" -ge 22 ] 2>/dev/null; then
    NODE_OK=1
  fi
fi
if [ "$NODE_OK" = "1" ]; then ok "node 22+"; else falta "node 22 ou mais novo"; fi

if [ -d "$HOME/.agents/skills/editor-video" ]; then ok "skill editor-video"; else falta "skill editor-video em ~/.agents/skills/editor-video"; fi
if [ -d "$HOME/.editor-video/motion-pro" ]; then ok "Motion Pro"; else falta "Motion Pro em ~/.editor-video/motion-pro"; fi

echo
echo "O que apareceu como falta está explicado no README."
echo "Sem a skill editor-video e o Motion Pro o agente abre, mas não renderiza."
echo
echo "Pronto. Reinicie o OpenCode e digite tioedit."
