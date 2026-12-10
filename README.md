# Cassino — restauração da aplicação original

Este repositório está sendo preparado para restaurar a aplicação PHP/MySQL do backup original. **O código genérico de demonstração foi removido.**

## Estado da restauração

- Runtime planejado: PHP 8.3 + Apache + MySQL 8.4 via Docker Compose.
- Configuração de banco por variáveis de ambiente.
- GitHub Pages não executa PHP; a aplicação precisa de VPS/hospedagem com Docker ou PHP/MySQL.
- O backup original contém código, jogos, imagens, uploads e um dump SQL. O dump, logs, arquivos de configuração com segredos e dados privados não devem ser versionados.
- O conteúdo integral do backup (incluindo os arquivos binários dos jogos e imagens) ainda precisa ser transferido para este repositório. Os arquivos de infraestrutura aqui não significam que a aplicação original já esteja publicada.

## Executar quando o código original estiver presente

Consulte [README-DOCKER.md](README-DOCKER.md).

## Segurança

Use somente dados fictícios em testes. Não publique credenciais de provedores, tokens, chaves de criptografia, dados de usuários, saldos, transações, dumps SQL ou logs. Configure segredos no ambiente de hospedagem.
