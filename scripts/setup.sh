#!/bin/bash
# setup.sh — Configuración inicial de OpenClaw + Ollama para Fly.io
# Ekusmedios Networking

set -e

echo "======================================="
echo "  OpenClaw + Ollama Setup — Ekusmedios"
echo "======================================="

command -v flyctl >/dev/null 2>&1 || { echo "❌ flyctl no instalado. Visita https://fly.io/docs/hands-on/install-flyctl/"; exit 1; }
command -v ollama >/dev/null 2>&1 || { echo "❌ Ollama no instalado. Ejecuta: curl -fsSL https://ollama.com/install.sh | sh"; exit 1; }

echo "✅ Dependencias OK"

echo "📦 Descargando modelos..."
ollama pull gemma4
ollama pull dolphin-mistral
echo "✅ Modelos descargados"

LOCAL_IP=$(hostname -I | awk '{print $1}')
echo "🌐 IP local detectada: $LOCAL_IP"

echo "🔐 Iniciando sesión en Fly.io..."
flyctl auth login

echo "🚀 Configurando app en Fly.io..."
flyctl launch --config fly.toml --no-deploy --name openclaw-ekusmedios
flyctl volumes create openclaw_data --size 1 --region mia

echo "🔑 Configurando URL de Ollama..."
flyctl secrets set OPENCLAW_OLLAMA_BASE_URL="http://${LOCAL_IP}:11434/v1"

echo "🚀 Desplegando..."
flyctl deploy

echo ""
echo "✅ ¡Listo! OpenClaw está corriendo en Fly.io con Ollama local."
echo "🔗 URL: https://openclaw-ekusmedios.fly.dev"
echo ""
echo "Modelos disponibles:"
echo "  • gemma4 (principal)"
echo "  • dolphin-mistral (uncensored)"
