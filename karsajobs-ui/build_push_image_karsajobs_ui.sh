#!/bin/bash
# Script untuk build & push image frontend (karsajobs-ui) ke GitHub Container Registry (GHCR)
# PENTING: ubah VUE_APP_BACKEND di berkas .env menjadi http://<minikube ip>:30080
#          SEBELUM menjalankan script ini (nilai env Vue ditanam saat build).
# Cara pakai:
#   export GITHUB_USERNAME=<username_github_anda>
#   export PASSWORD_GITHUB=<personal_access_token_dengan_scope_write:packages>
#   ./build_push_image_karsajobs_ui.sh

# Berhenti jika ada perintah yang gagal
set -e

# Nama image: ghcr.io/<username>/karsajobs-ui:latest
IMAGE="ghcr.io/${GITHUB_USERNAME}/karsajobs-ui:latest"

# 1. Build Docker image dari Dockerfile yang disediakan
docker build -t "$IMAGE" .

# 2. Login ke GHCR menggunakan token dari environment variable
echo "$PASSWORD_GITHUB" | docker login ghcr.io -u "$GITHUB_USERNAME" --password-stdin

# 3. Push image ke GHCR
docker push "$IMAGE"
