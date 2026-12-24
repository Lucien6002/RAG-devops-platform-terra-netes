#!/usr/bin/env bash
# Installe les outils qui ne sont pas fournis par le devcontainer (kind),
# puis vérifie que tout est disponible.
set -euo pipefail

KIND_VERSION="${KIND_VERSION:-latest}"

if ! command -v kind >/dev/null 2>&1; then
  case "$(uname -m)" in
    x86_64)  ARCH="amd64" ;;
    aarch64) ARCH="arm64" ;;
    *) echo "Architecture non supportée : $(uname -m)" >&2; exit 1 ;;
  esac

  if [ "$KIND_VERSION" = "latest" ]; then
    URL="https://github.com/kubernetes-sigs/kind/releases/latest/download/kind-linux-${ARCH}"
  else
    URL="https://github.com/kubernetes-sigs/kind/releases/download/${KIND_VERSION}/kind-linux-${ARCH}"
  fi

  echo "Installation de kind (${KIND_VERSION})..."
  curl -fsSL -o /tmp/kind "$URL"
  sudo install -m 0755 /tmp/kind /usr/local/bin/kind
  rm -f /tmp/kind
fi

bash "$(dirname "$0")/check-tools.sh"
