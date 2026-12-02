#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <hugo-version>" >&2
  echo "Example: $0 0.154.4" >&2
  exit 1
fi

HUGO_VERSION="${1#v}"
ARCHIVE="hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz"
URL="https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/${ARCHIVE}"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Downloading Hugo v${HUGO_VERSION}..."
curl -fsSL "$URL" -o "${TMP_DIR}/${ARCHIVE}"

echo "Installing to /usr/local/bin/hugo (requires sudo)..."
sudo tar -C /usr/local/bin -xf "${TMP_DIR}/${ARCHIVE}" hugo

echo "Installed: $(hugo version)"
