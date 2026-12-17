# Patch fixado: o tunnel roda com --no-autoupdate, então só atualiza via rebuild.
FROM cloudflare/cloudflared:2026.12.1 AS upstream

FROM debian:12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
      wget \
      ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY --from=upstream /usr/local/bin/cloudflared /usr/local/bin/cloudflared

ENTRYPOINT ["cloudflared"]
