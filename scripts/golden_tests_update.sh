#!/bin/sh

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

TAG="zodart-form-"

podman run --rm \
	--platform=linux/amd64 \
	--mount type=bind,src=${PROJECT_ROOT}/test,dst=/app/test \
	"localhost/${TAG}golden-test" \
	-c 'flutter test ./test/golden/fields/z_text_field/z_text_field_simple.dart --update-goldens'
