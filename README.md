# Zenith

Ambiente de produção/desenvolvimento em Docker com Nginx (Brotli), PHP-FPM, PostgreSQL e Cloudflare Tunnel.

## Serviços
- **nginx**: Servidor web com compressão Brotli
- **php**: PHP-FPM 8.5 com suporte a GD, ZIP, PostgreSQL e MySQL
- **postgresql**: PostgreSQL 18 com init script parametrizado
- **cloudflared**: Tunnel Cloudflare para exposição segura
- **logrotate**: Rotação automática de logs (isolado, sem rede)

## Estrutura
```
composes/      # Definições individuais de serviços
containers/    # Dockerfiles e configurações
vhosts/        # Projetos por domínio
scripts/       # Scripts de inicialização e manutenção
logs/          # Logs dos serviços (nginx, php, postgresql)
```
