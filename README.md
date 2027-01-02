# PairDrop - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/pairdrop-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/pairdrop-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17240/badge)](https://www.bestpractices.dev/projects/17240)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fpairdrop%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fpairdrop%2Fsupply-chain.json)](https://github.com/dgcosenza/pairdrop-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fpairdrop%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/pairdrop-docker?label=version&logo=github)](https://github.com/dgcosenza/pairdrop-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/pairdrop-docker?label=released&logo=github)](https://github.com/dgcosenza/pairdrop-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/pairdrop-docker?logo=github)](https://github.com/dgcosenza/pairdrop-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/pairdrop?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/pairdrop)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/pairdrop/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/pairdrop)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/pkgs/container/pairdrop)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/pairdrop-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--3.0--only-green?logo=opensourceinitiative&logoColor=white)](https://github.com/schlagmichdoch/PairDrop/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/pairdrop-docker?logo=github)](https://github.com/dgcosenza/pairdrop-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Cloud, Docs & Files):** Self-hosted browser-based peer-to-peer file sharing app (AirDrop alternative) for sending files and text across phones, tablets, and desktops on local or remote networks.

A hardened, rootless, read-only-rootfs **PairDrop** local network and WebRTC file sharing container built from official source on **Debian 13 (`trixie-slim`) + Node 24 LTS**. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/pairdrop`](https://hub.docker.com/r/dgcosenza/pairdrop)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/pairdrop`](https://github.com/dgcosenza/pairdrop-docker/pkgs/container/pairdrop) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/pairdrop`](https://gitlab.com/dgcosenza/containers/container_registry/13089848) (identical signed digest)
- **Source Repository:** [`dgcosenza/pairdrop-docker`](https://github.com/dgcosenza/pairdrop-docker)

## Overview

`dgcosenza/pairdrop` is a drop-in, zero-fixable-CVE replacement for `lscr.io/linuxserver/pairdrop`. It builds official `schlagmichdoch/PairDrop` releases in a Node 24 builder stage and copies only the `/usr/local/bin/node` binary and production dependencies into `debian:13.8-slim` (eliminating `npm` and `corepack` from the runtime image). It runs strictly as non-root **UID/GID `1000:1000`** with `read_only: true` and `cap_drop: [ALL]`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| PairDrop | `1.11.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 98.0 MB, arm64: 263.2 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/pairdrop@sha256:003a515afa807556be494bc10c98fa48f11d20affce093a25f9540239b84b1b9` |
| GHCR mirror | `ghcr.io/dgcosenza/pairdrop@sha256:003a515afa807556be494bc10c98fa48f11d20affce093a25f9540239b84b1b9` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/pairdrop@sha256:003a515afa807556be494bc10c98fa48f11d20affce093a25f9540239b84b1b9` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/pairdrop`), **GHCR** (`ghcr.io/dgcosenza/pairdrop`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/pairdrop`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `1.11.3`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/pairdrop@sha256:<digest>` or `ghcr.io/dgcosenza/pairdrop@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name pairdrop --restart unless-stopped \
  --read-only --tmpfs /tmp:uid=1000,gid=1000 \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -p 127.0.0.1:3000:3000 \
  dgcosenza/pairdrop:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/pairdrop-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  pairdrop:
    image: dgcosenza/pairdrop:latest
    container_name: pairdrop
    restart: unless-stopped
    read_only: true
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    tmpfs:
      - /tmp:uid=1000,gid=1000
    ports:
      - "127.0.0.1:3000:3000"
    environment:
      TZ: "Etc/UTC"
      PORT: "3000"
      RATE_LIMIT: "false"
      WS_FALLBACK: "false"
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `PORT` | `3000` | HTTP listening port for the PairDrop web and signaling server. |
| `RATE_LIMIT` | `false` | Set to `true` to enable request rate limiting (`--rate-limit`). |
| `WS_FALLBACK` | `false` | Set to `true` to enable WebSocket fallback when WebRTC is blocked. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** `3000/tcp` (PairDrop WebUI & WebSocket signaling). **Volumes:** None required (stateless signaling server). **User:** `pairdrop` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/pairdrop-healthcheck"]
```

Probes `http://127.0.0.1:${PORT}/` and verifies HTTP `200` with `PairDrop` HTML content.

## Upgrade / Migration from `linuxserver/pairdrop`

1. Replace image with `dgcosenza/pairdrop@sha256:<digest>`.
2. Keep `RATE_LIMIT`, `WS_FALLBACK`, and port `3000`; enable `read_only: true` and `cap_drop: [ALL]`.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/pairdrop-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/pairdrop:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/pairdrop:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/pairdrop:latest)

gh attestation verify oci://ghcr.io/dgcosenza/pairdrop:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/pairdrop-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/pairdrop:local .
./tests/smoke.sh dgcosenza/pairdrop:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/pairdrop-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:33 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Zero `npm` in runtime:** Copies only `/usr/local/bin/node` and production `node_modules` into `debian:13.8-slim`.
- **Stateless & `read_only: true`:** Runs with an immutable root filesystem.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: GPL-3.0-only`) are licensed under the [MIT License](https://github.com/dgcosenza/pairdrop-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/pairdrop-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [schlagmichdoch/PairDrop](https://github.com/schlagmichdoch/PairDrop).
