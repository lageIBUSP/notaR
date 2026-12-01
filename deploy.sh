#!/bin/sh
set -e

if [ ! -f .env ]; then
    echo "ERRO: Não existe arquivo .env." >&2
    echo "Copie .env.example para .env e configure o ambiente antes do deploy." >&2
    exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
    echo "ERRO: Docker Compose moderno não encontrado. Instale o plugin Docker Compose (2.20 ou superior)." >&2
    exit 1
fi

if ! docker compose up --help | grep -q -- '--wait'; then
    echo "ERRO: Docker Compose sem suporte a up --wait. Atualize o plugin Docker Compose." >&2
    exit 1
fi

git pull
docker compose config --quiet
docker compose down
docker compose build
docker compose up -d --wait app mysql r
docker compose exec -T app bash docker-deploy.sh