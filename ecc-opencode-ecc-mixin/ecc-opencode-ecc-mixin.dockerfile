# syntax=docker/dockerfile:1
# Everything Claude Code (ECC) mixin Dockerfile.
#
# Build stage: installs git (node/npm already present), runs setup-ecc.sh
# which clones ECC, builds it and runs install.sh --profile full
# --target opencode --enable-hooks, writing into $HOME/.config/opencode.
# $HOME is a temporary build dir (never /root). The resulting ECC tree is
# copied into the final scratch image at /home/agent/.config/opencode.
#
# Final stage: FROM scratch, ships only the ECC config tree plus the helper
# scripts. No entrypoint, user, home or workspace changes — the workload
# keeps its own.

FROM node:24-slim AS build
ARG ECC_HOME=/home/ecc
ENV HOME=$ECC_HOME
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates jq \
 && mkdir -p "$ECC_HOME" \
 && apt-get clean && rm -rf /var/lib/apt/lists/*
COPY files/setup-ecc.sh /tmp/setup-ecc.sh
RUN chmod +x /tmp/setup-ecc.sh && /tmp/setup-ecc.sh

FROM scratch
COPY --chown=1000:1000 --from=build /home/ecc/.config/opencode /home/agent/.config/opencode
COPY files/setup-ecc.sh /usr/local/bin/setup-ecc.sh
COPY files/verify-ecc.sh /usr/local/bin/verify-ecc.sh
COPY context.md /usr/share/sandbox/kit/ecc-opencode-ecc-mixin/context.md
