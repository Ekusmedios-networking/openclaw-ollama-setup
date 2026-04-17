#!/bin/bash
# update-models.sh — Actualiza modelos de Ollama
# Ekusmedios Networking

set -e

echo "🔄 Actualizando modelos Ollama..."

ollama pull gemma4
ollama pull dolphin-mistral

echo "✅ Modelos actualizados:"
ollama list

echo "♻️  Reiniciando Ollama..."
pkill ollama || true
sleep 2
OLLAMA_HOST=0.0.0.0 ollama serve &
echo "✅ Ollama corriendo en 0.0.0.0:11434"
