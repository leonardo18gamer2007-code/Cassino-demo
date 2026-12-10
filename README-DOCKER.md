# Executar o site original com Docker

Este projeto é PHP + Apache + MySQL. GitHub Pages não executa PHP; use Docker em um servidor/VPS ou hospedagem compatível com containers.

## Requisitos
- Docker Engine e Docker Compose v2.
- Cópia local do dump original `dbalanvanca.sql` (não publique esse arquivo no GitHub).

## Preparação
1. Copie `.env.example` para `.env`.
2. Defina `DB_ROOT_PASSWORD` e `DB_PASSWORD` com senhas fortes e exclusivas.
3. Coloque o dump `dbalanvanca.sql` na raiz do projeto, sem adicioná-lo ao Git.
4. Importe o banco: `sh scripts/import-database.sh`.
5. Construa e inicie: `docker compose up -d --build`.
6. Acesse `http://localhost:8080` (ou a porta definida em `WEB_PORT`).

## Observações
- O dump foi produzido pelo MySQL 8.4.3; o serviço usa MySQL 8.4.
- PHP 8.3 com mysqli, PDO MySQL, mbstring, GD, ZIP, cURL, EXIF e Intl.
- A conexão lê DB_HOST, DB_PORT, DB_DATABASE, DB_USERNAME e DB_PASSWORD. Em Docker, DB_HOST=db.
- O banco é persistido no volume mysql_data. `docker compose down -v` apaga os dados.
- Dump original, logs, backups e .env são excluídos do Git por segurança.
- Configure HTTPS, domínio, firewall, backups e credenciais externas antes de expor o serviço.
- Integrações de jogos e pagamentos exigem credenciais e URLs de callback válidas. Teste primeiro em ambiente isolado e com créditos fictícios.
- API_SECRET_KEY protege o callback geral. Gere um token novo e atualize o provedor.
- ENCRYPTION_SECRET_KEY e ENCRYPTION_SECRET_IV devem manter os valores originais se houver dados criptografados no banco.
