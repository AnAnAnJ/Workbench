#!/usr/bin/env sh
set -eu

IMAGE_NAME="${IMAGE_NAME:-qh-workbench}"
IMAGE_TAG="${IMAGE_TAG:-amd64}"
OUTPUT_TAR="${OUTPUT_TAR:-qh-workbench-amd64.tar}"

docker buildx build \
  --platform linux/amd64 \
  --tag "${IMAGE_NAME}:${IMAGE_TAG}" \
  --load \
  .

docker save "${IMAGE_NAME}:${IMAGE_TAG}" \
  --output "${OUTPUT_TAR}"

printf 'Built image: %s:%s\nSaved tar: %s\n' "${IMAGE_NAME}" "${IMAGE_TAG}" "${OUTPUT_TAR}"
