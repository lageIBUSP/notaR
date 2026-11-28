#!/bin/sh
set -e

if [ ! -f .env ]; then
    echo "ERRO: Não existe arquivo .env." >&2
    echo "Copie .env.example para .env e configure o ambiente antes do deploy." >&2
    exit 1
fi

git pull
COMPOSE="docker compose"
CONTAINER="notar-app-1"
if command -v docker-compose; then
	echo "Using docker-compose"
	COMPOSE="docker-compose"
	CONTAINER="notar_app_1"
fi

$COMPOSE down
$COMPOSE build
$COMPOSE up -d --wait
docker exec -t --env-file .env $CONTAINER ./docker-deploy.sh
