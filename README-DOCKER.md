# Executar a aplicação original com Docker

O projeto é PHP + Apache + MySQL. GitHub Pages não executa PHP; use uma VPS ou hospedagem compatível com Docker.

## Requisitos
- Docker Engine e Docker Compose v2.
- Arquivos da aplicação original na raiz do repositório.
- Dump SQL original disponível localmente, sem adicioná-lo ao Git.

## Preparação
1. Copie `.env.example` para `.env`.
2. Defina `DB_ROOT_PASSWORD` e `DB_PASSWORD` com senhas fortes, diferentes e exclusivas.
3. Coloque o dump original `dbalanvanca.sql` na raiz do projeto apenas na máquina/servidor de implantação.
4. Importe o banco: `sh scripts/import-database.sh`.
5. Inicie: `docker compose up -d --build`.
6. Acesse `http://localhost:8080` (ou a porta definida em `WEB_PORT`).

## Ambiente
- MySQL 8.4 (o dump original foi gerado em MySQL 8.4.3).
- PHP 8.3 + Apache; extensões mysqli, PDO MySQL, mbstring, GD, ZIP, cURL, EXIF e Intl.
- O banco usa volume persistente `mysql_data`.
- `docker compose down -v` apaga o volume do banco.

## Antes de publicar
- Configure HTTPS, domínio, firewall e backups.
- Use credenciais próprias para o ambiente de teste.
- Não reutilize tokens/chaves expostos no backup. Se houver dados criptografados que dependam de chaves antigas, migre-os de forma controlada; não publique as chaves.
- Configure URLs e credenciais dos provedores somente em ambiente privado.
- Mantenha depósitos/saques reais desativados e use créditos fictícios até concluir auditoria técnica e legal.
- O dump SQL, logs, backups, uploads privados e o arquivo `.env` não devem ser enviados ao GitHub.
