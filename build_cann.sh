#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

docker build -t ascendai/cann:latest \
  -f cann/9.3.0-beta.2-950-ubuntu22.04-py3.10/Dockerfile \
  --build-arg http_proxy="${http_proxy:-}" \
  --build-arg https_proxy="${https_proxy:-}" \
  --build-arg HTTP_PROXY="${HTTP_PROXY:-}" \
  --build-arg HTTPS_PROXY="${HTTPS_PROXY:-}" \
  .
