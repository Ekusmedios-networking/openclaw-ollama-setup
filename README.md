# OpenClaw + Ollama en Fly.io

> Despliega OpenClaw en Fly.io usando modelos locales via Ollama — **costo $0 de API**.

## Modelos incluidos
- `gemma4` — Modelo principal de Google (131k context window)
- `dolphin-mistral` — Modelo uncensored, optimizado para agentes

## Requisitos
- Cuenta en [Fly.io](https://fly.io) (tier gratuito funciona)
- `flyctl` instalado
- Ollama corriendo en tu máquina local con los modelos descargados
- Mínimo 2 GB de RAM en la VM de Fly

## Inicio rápido

### 1. Clonar el repo
```bash
git clone https://github.com/Ekusmedios-networking/openclaw-ollama-setup.git
cd openclaw-ollama-setup
```

### 2. Instalar modelos en Ollama (máquina local)
```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama pull gemma4
ollama pull dolphin-mistral
OLLAMA_HOST=0.0.0.0 ollama serve
```

### 3. Desplegar en Fly.io
```bash
flyctl auth login
flyctl launch --config fly.toml --no-deploy
flyctl volumes create openclaw_data --size 1 --region mia
flyctl secrets set OPENCLAW_OLLAMA_BASE_URL=http://TU_IP_LOCAL:11434/v1
flyctl deploy
```

### 4. Verificar
```bash
flyctl status
flyctl logs
```

## Estructura
```
.
├── fly.toml
├── .dockerignore
├── .github/workflows/deploy.yml
├── config/openclaw.json
├── scripts/setup.sh
└── scripts/update-models.sh
```

## CI/CD
Cada push a `main` despliega automáticamente. Agrega `FLY_API_TOKEN` como secret en GitHub.

## Licencia
MIT — Ekusmedios Networking
