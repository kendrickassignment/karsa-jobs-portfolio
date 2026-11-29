#!/bin/bash
# Script untuk build & push image backend (karsajobs) ke GitHub Container Registry (GHCR)
# Cara pakai:
#   export GITHUB_USERNAME=<username_github_anda>
#   export PASSWORD_GITHUB=<personal_access_token_dengan_scope_write:packages>
#   ./build_push_image_karsajobs.sh

# Berhenti jika ada perintah yang gagal agar tahapan tidak lanjut dalam kondisi error
set -e

# Nama image: ghcr.io/<username>/karsajobs:latest (nama harus huruf kecil)
IMAGE="ghcr.io/${GITHUB_USERNAME}/karsajobs:latest"

# 1. Build Docker image dari Dockerfile yang disediakan
docker build -t "$IMAGE" .

# 2. Login ke GHCR; token dibaca dari environment variable agar tidak terekspos
echo "$PASSWORD_GITHUB" | docker login ghcr.io -u "$GITHUB_USERNAME" --password-stdin

# 3. Push image ke GHCR
docker push "$IMAGE"
