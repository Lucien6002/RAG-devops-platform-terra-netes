#!/usr/bin/env bash
# Vérifie que les outils du projet sont installés et affiche leur version.
set -uo pipefail

missing=0

check() {
  local name="$1"
  shift
  if command -v "$name" >/dev/null 2>&1; then
    printf '%-10s OK        ' "$name"
    "$@" 2>&1 | head -n 1
  else
    printf '%-10s MANQUANT\n' "$name"
    missing=1
  fi
}

check python3   python3 --version
check docker    docker --version
check kubectl   kubectl version --client
check helm      helm version --short
check kind      kind version
check terraform terraform version
check gh        gh --version

if [ "$missing" -ne 0 ]; then
  echo
  echo "Au moins un outil est manquant : reconstruis le Codespace (palette de commandes > Codespaces: Rebuild Container)."
  exit 1
fi

echo
echo "Tous les outils sont disponibles."
