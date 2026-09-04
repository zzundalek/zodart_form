#!/bin/sh

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

TAG="zodart-form-"

podman build \
	--platform=linux/amd64 \
	-t "${TAG}golden-test" \
	-f "$PROJECT_ROOT/container/Containerfile" \
	"$PROJECT_ROOT/"
