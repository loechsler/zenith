# Zenith

Ambiente de produção/desenvolvimento em Docker com Nginx (Brotli), PHP-FPM, PostgreSQL e Cloudflare Tunnel.

## Serviços
- **nginx**: Servidor web 1.30.9 com compressão Brotli
- **php**: PHP-FPM 8.5.13 com suporte a GD, ZIP, PostgreSQL e MySQL
- **postgresql**: PostgreSQL 18.7 com init script parametrizado
- **cloudflared**: Tunnel Cloudflare 2026.12.1 para exposição segura
- **logrotate**: Rotação automática de logs (isolado, sem rede)

## Versões

As versões ficam fixadas no `FROM` de cada `containers/<serviço>/Dockerfile`.
Os arquivos em `composes/` apenas apontam o `build.context` para esses
Dockerfiles — não definem versão. Evite tags flutuantes (`latest`, `8.5`, `18`):
elas podem deixar a imagem presa a um patch com vulnerabilidades conhecidas.

| Serviço | Imagem base | Dockerfile |
| --- | --- | --- |
| nginx | `fholzer/nginx-brotli:v1.30.9` | `containers/nginx/Dockerfile` |
| php | `php:8.5.13-fpm-bookworm` | `containers/php/Dockerfile` |
| postgresql | `postgres:18.7` | `containers/postgresql/Dockerfile` |
| cloudflared | `cloudflare/cloudflared:2026.12.1` | `containers/cloudflare/Dockerfile` |
| logrotate | `alpine:3.24.1` + `logrotate=3.22.0-r0` | `containers/logrotate/Dockerfile` |

Para atualizar: editar o `FROM`, rodar `make build` e `docker compose up -d`,
depois conferir a versão dentro do container. **`make up` sozinho não
reconstrói a imagem** — ele só recria o container se a imagem mudou.

## Instalação

```bash
cp .env.example .env      # preencher token do túnel e variáveis DB_*
make build                # constrói as imagens a partir dos Dockerfiles
make up                   # sobe os 5 serviços em background
```

As redes `public_network` e `private_network` são criadas e gerenciadas pelo
Compose (nenhuma é `external`). O script `scripts/01-app-user.sh` cria o usuário
e o banco do app apenas na primeira inicialização do volume `pgdata`.

## Estrutura
```
compose.yaml   # Entry point: inclui composes/ e define as redes
composes/      # Definições individuais de serviços
containers/    # Dockerfiles e configurações
vhosts/        # Projetos por domínio
projects/      # Projetos de aplicação atendidos pelo nginx/php
scripts/       # Scripts de inicialização e manutenção
logs/          # Logs dos serviços (nginx, php, postgresql)
```

## Política de restart

Todos os serviços usam `restart: always`. Manter essa uniformidade é importante:
com `unless-stopped`, o Docker registra que o container foi parado
explicitamente e **não** o reinicia quando o daemon volta a subir — o serviço
fica fora do ar até alguém iniciá-lo à mão.

Foi o que aconteceu com o `cloudflared`, o único que estava como
`unless-stopped`: após cada reinício do Docker os demais containers voltavam
sozinhos e o túnel não. Corrigido em `composes/cloudflared.yaml`.

A política fica gravada no container, então alterar o compose só vale na próxima
recriação. Para aplicar a um container já existente, sem derrubá-lo:

```bash
docker update --restart=always <container>
```

Para conferir a política de todos de uma vez:

```bash
docker inspect $(docker ps -q) --format '{{.Name}}: {{.HostConfig.RestartPolicy.Name}}'
```
