#!/bin/sh
set -eu

DB_CONTAINER="${DB_CONTAINER:-cassino-db-1}"
SQL_FILE="${SQL_FILE:-dbalanvanca.sql}"

if [ ! -f "$SQL_FILE" ]; then
  echo "Arquivo SQL não encontrado: $SQL_FILE" >&2
  echo "Coloque o dump original na raiz do projeto. Ele não deve ser enviado ao Git." >&2
  exit 1
fi

echo "Aguardando o MySQL ficar saudável..."
until docker compose exec -T db sh -c 'mysqladmin ping -h 127.0.0.1 -uroot -p"$MYSQL_ROOT_PASSWORD" --silent' >/dev/null 2>&1; do
  sleep 2
done

echo "Importando $SQL_FILE no banco configurado..."
docker compose exec -T db sh -c 'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' < "$SQL_FILE"

MIGRATION="next/migrations/add_record_big_win_ativo.sql"
if [ -f "$MIGRATION" ]; then
  echo "Aplicando migração $MIGRATION..."
  docker compose exec -T db sh -c 'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' < "$MIGRATION"
fi

echo "Importação concluída."
