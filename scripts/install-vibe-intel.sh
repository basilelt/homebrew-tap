#!/usr/bin/env bash
set -euo pipefail

REPO="${1:-basilelt/homebrew-tap}"
VERSION="${2:-}"

if [[ -z "${VERSION}" ]]; then
  TAG=$(gh release list -R "${REPO}" --limit 100 --json tagName,createdAt \
    -q '[.[] | select(.tagName | startswith("vibe-"))] | sort_by(.createdAt) | last | .tagName')
  if [[ -z "${TAG}" ]]; then
    echo "No vibe-* release in ${REPO}" >&2
    exit 1
  fi
else
  TAG="vibe-${VERSION}"
fi

DIR="${HOME}/.vibe-wheels/${TAG}"
rm -rf "${DIR}"
mkdir -p "${DIR}"
gh release download "${TAG}" -R "${REPO}" -D "${DIR}" -p '*.whl'

uv tool install --force --python 3.14 \
  --no-index --find-links "${DIR}" mistral-vibe

vibe --version
