#!/usr/bin/env bash
# Builds upload ZIPs from agent-plugin/ (Agent Plugins 1.0.0 format).
#   parole-agent-plugin-<v>.zip  full plugin: skills + local MCP server (Cursor / Grok Build, Codex desktop)
#   parole-codex-<v>.zip         skills only, for OpenAI's public plugin directory (no local stdio MCP there)
set -euo pipefail
cd "$(dirname "$0")/.."
out="${1:-dist}"; mkdir -p "$out"; out="$(cd "$out" && pwd)"
v=$(python3 -c "import json;print(json.load(open('agent-plugin/plugin.json'))['version'])")
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp -R agent-plugin "$tmp/parole"
(cd "$tmp" && rm -f "$out/parole-agent-plugin-$v.zip" && zip -qrX "$out/parole-agent-plugin-$v.zip" parole)
rm "$tmp/parole/mcp.json"
(cd "$tmp" && rm -f "$out/parole-codex-$v.zip" && zip -qrX "$out/parole-codex-$v.zip" parole)
ls -l "$out"/parole-*-"$v".zip
