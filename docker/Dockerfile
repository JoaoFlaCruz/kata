FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    clang \
    gdb \
    cmake \
    ninja-build \
    git \
    pkg-config \
    ccache \
    ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Opcional: usuário não-root (evita arquivos root no host)
ARG USER=dev
ARG UID=1000
ARG GID=1000

RUN set -eux; \
    # Cria grupo se o GID ainda não existir; senão reaproveita o nome existente
    if ! getent group "${GID}" >/dev/null; then \
      groupadd -g "${GID}" "${USER}"; \
    fi; \
    GROUP_NAME="$(getent group "${GID}" | cut -d: -f1)"; \
    # Cria usuário se o UID ainda não existir; senão reaproveita
    if ! id -u "${UID}" >/dev/null 2>&1; then \
      useradd -m -u "${UID}" -g "${GROUP_NAME}" -s /bin/bash "${USER}"; \
    fi
