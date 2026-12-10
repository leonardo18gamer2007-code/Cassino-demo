#!/usr/bin/env sh
set -eu

if [ ! -f "dbalanvanca.sql" ]; then
  echo "ERRO: dbalanvanca.sql não encontrado na raiz do projeto." >&2
  exit 1
fi
if [ ! -f .env ]; then
  echo "ERRO: .env não encontrado. Copie .env.example e configure as senhas." >&2
  exit 1
fi

set -a
. ./.env
set +a
: "${DB_ROOT_PASSWORD:?Defina DB_ROOT_PASSWORD no .env}"
: "${DB_DATABASE:=alavancabet}"

echo "Aguardando MySQL..."
docker compose up -d db
until docker compose exec -T db mysqladmin ping -h 127.0.0.1 -uroot -p"$DB_ROOT_PASSWORD" --silent >/dev/null 2>&1; do
  sleep 2
done

echo "Importando banco..."
docker compose exec -T db mysql -uroot -p"$DB_ROOT_PASSWORD" "$DB_DATABASE" < dbalanvanca.sql
if [ -f next/migrations/add_record_big_win_ativo.sql ]; then
  docker compose exec -T db mysql -uroot -p"$DB_ROOT_PASSWORD" "$DB_DATABASE" < next/migrations/add_record_big_win_ativo.sql
fi
echo "Importação concluída."
