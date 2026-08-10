#!/usr/bin/env sh
set -eu

IMAGE_NAME="${IMAGE_NAME:-qh-wordbench}"
IMAGE_TAG="${IMAGE_TAG:-amd64}"
OUTPUT_TAR="${OUTPUT_TAR:-qh-wordbench-amd64.tar}"
SCRIPT_DIR="$(CDPATH= cd "$(dirname "$0")" && pwd)"

docker buildx build \
  --platform linux/amd64 \
  --tag "${IMAGE_NAME}:${IMAGE_TAG}" \
  --load \
  "${SCRIPT_DIR}"

docker save "${IMAGE_NAME}:${IMAGE_TAG}" \
  --output "${OUTPUT_TAR}"

printf 'Built image: %s:%s\nSaved tar: %s\n' "${IMAGE_NAME}" "${IMAGE_TAG}" "${OUTPUT_TAR}"
