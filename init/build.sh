#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE_DIR="${SCRIPT_DIR}/images"

NAMESPACE="${NAMESPACE:-network-lab}"
VERSION="${VERSION:-1.0}"

shopt -s nullglob

for dockerfile in "${IMAGE_DIR}"/Dockerfile.*; do

    filename="$(basename "$dockerfile")"

    name="${filename#Dockerfile.}"
    name="${name//./-}"

    image="${NAMESPACE}/${name}:${VERSION}"

    echo "========================================"
    echo "Building: ${image}"
    echo "========================================"

    docker build \
        -f "$dockerfile" \
        -t "$image" \
        "$IMAGE_DIR"
done
echo "All images built successfully."
