# syntax=docker/dockerfile:1.7

ARG NODE_BASE=node:24-trixie-slim@sha256:83079001d4ca6bf276035aa1c7b819b9542fc87a858a4fdc52ccc014bbf92143
ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG PAIRDROP_VERSION=1.11.3

FROM ${NODE_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG PAIRDROP_VERSION
ARG DEBIAN_FRONTEND=noninteractive
WORKDIR /opt/pairdrop

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates git \
    && rm -rf /var/lib/apt/lists/* \
    && git clone --depth 1 --branch "v${PAIRDROP_VERSION}" https://github.com/schlagmichdoch/PairDrop.git /opt/pairdrop \
    && rm -rf /opt/pairdrop/.git /opt/pairdrop/.github /opt/pairdrop/package-lock.json \
    && npm install --omit=dev --no-audit --no-fund \
    && if node -e 'process.exit(JSON.parse(require("fs").readFileSync("/opt/pairdrop/node_modules/ua-parser-js/package.json","utf8")).version.startsWith("2.") ? 0 : 1)'; then \
        sed -i 's|^import parser from "ua-parser-js";|import {UAParser} from "ua-parser-js";|; s|let ua = parser(|let ua = UAParser(|' /opt/pairdrop/server/peer.js; \
    fi \
    && rm -rf /root/.npm

FROM ${DEBIAN_BASE} AS runtime-root

ARG PAIRDROP_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/pairdrop-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libatomic1 \
        libstdc++6 \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 pairdrop \
    && useradd --uid 1000 --gid 1000 --home-dir /opt/pairdrop --shell /usr/sbin/nologin pairdrop

COPY --from=builder /usr/local/bin/node /usr/local/bin/node
COPY --from=builder --chown=1000:1000 /opt/pairdrop /opt/pairdrop
COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/pairdrop-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/pairdrop-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG PAIRDROP_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/pairdrop-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    NODE_ENV=production \
    PORT=3000 \
    RATE_LIMIT=false \
    WS_FALLBACK=false

WORKDIR /opt/pairdrop
EXPOSE 3000/tcp

USER 1000:1000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/pairdrop-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/pairdrop-entrypoint"]

LABEL org.opencontainers.image.title="PairDrop Local File Sharing (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless source-built multi-arch PairDrop WebRTC file sharing server on Debian 13 (trixie-slim) with 0 fixable CVEs, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/pairdrop" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${PAIRDROP_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="GPL-3.0-only AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.pairdrop.upstream_version="${PAIRDROP_VERSION}"
