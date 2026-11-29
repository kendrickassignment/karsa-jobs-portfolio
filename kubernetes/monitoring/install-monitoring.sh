#!/bin/bash
# Deploy Prometheus & Grafana ke Namespace "monitoring" menggunakan Helm
set -e
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm install prometheus prometheus-community/prometheus -n monitoring
helm install grafana grafana/grafana -n monitoring --set service.type=NodePort
# Password admin Grafana:
#   kubectl get secret -n monitoring grafana -o jsonpath="{.data.admin-password}" | base64 --decode; echo
# Buka Grafana:  minikube service grafana -n monitoring
# Data source Prometheus URL: http://prometheus-server.monitoring.svc.cluster.local
# Import dashboard dari template Dicoding, lalu screenshot.
# Buat monitoring.txt:  kubectl get all -n monitoring > monitoring.txt
