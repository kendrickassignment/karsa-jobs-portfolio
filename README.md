# Karsa Jobs — Kubernetes Deployment & Monitoring

A hands-on deployment portfolio for the Karsa Jobs application, demonstrating containerization, Kubernetes orchestration, CI/CD, and application monitoring for Dicoding DevOps Microservices Project 2.

> **Project context:** The application code is based on the Karsa Jobs project provided through Dicoding's learning materials. This repository documents the deployment and infrastructure work carried out for the project; it does not claim original authorship of the starter application.

## Overview

This project packages and deploys the Karsa Jobs application, consisting of a Go backend, Vue.js frontend, and MongoDB database. The services are containerized with Docker and deployed to Kubernetes, with CI/CD pipelines configured through CircleCI and container images published to GitHub Container Registry (GHCR).

Prometheus and Grafana are used to provide cluster and monitoring visibility.

## Technology Stack

| Area | Technology |
|---|---|
| Backend | Go |
| Frontend | Vue.js |
| Database | MongoDB |
| Containerization | Docker |
| Orchestration | Kubernetes |
| Local Kubernetes environment | Minikube |
| CI/CD | CircleCI |
| Container registry | GitHub Container Registry (GHCR) |
| Monitoring | Prometheus, Grafana |
| Monitoring installation | Helm |

## Architecture

The application is composed of three main workloads:

- **Frontend:** Vue.js application exposed through a Kubernetes NodePort service.
- **Backend:** Go REST API exposed through a Kubernetes NodePort service.
- **Database:** MongoDB deployed as a StatefulSet, with persistent storage configuration and a Kubernetes Secret example for credentials.

The Kubernetes manifests are organized by component under `kubernetes/`.

```text
User
  |
  v
Vue.js Frontend
  |
  v
Go Backend API
  |
  v
MongoDB
```

Prometheus and Grafana provide monitoring components for the Kubernetes environment.

## Repository Structure

```text
.
├── karsajobs/                     # Go backend source and Docker configuration
├── karsajobs-ui/                  # Vue.js frontend source and Docker configuration
├── kubernetes/
│   ├── backend/                   # Backend Deployment and Service
│   ├── frontend/                  # Frontend Deployment and Service
│   ├── mongodb/                   # MongoDB StatefulSet, Service, storage and config
│   └── monitoring/                # Monitoring installation script
├── 08-kubernetes-resources.png    # Kubernetes resources evidence
├── ci-backend-success.png         # Backend CI pipeline evidence
├── ci-frontend-success.png        # Frontend CI pipeline evidence
├── dashboard-grafana.png         # Grafana dashboard evidence
├── link.txt                       # Published container image links
└── monitoring.txt                 # Captured monitoring / cluster information
```

## Screenshots

### Kubernetes Resources

![Kubernetes resources](08-kubernetes-resources.png)

### Backend CI Pipeline

![Backend CI pipeline](ci-backend-success.png)

### Frontend CI Pipeline

![Frontend CI pipeline](ci-frontend-success.png)

### Grafana Dashboard

![Grafana dashboard](dashboard-grafana.png)

## Container Images

The published container image package pages are listed in [`link.txt`](link.txt):

- [Karsa Jobs backend image — GHCR](https://github.com/kendrickassignment/a433-microservices/pkgs/container/karsajobs)
- [Karsa Jobs frontend image — GHCR](https://github.com/kendrickassignment/a433-microservices/pkgs/container/karsajobs-ui)

## Configuration Notes

### Frontend API endpoint

Use the provided `karsajobs-ui/.env.example` as a reference when configuring the frontend environment.

Set `VUE_APP_BACKEND` to the reachable backend endpoint for your environment. The example uses a Minikube NodePort address; replace the placeholder with the address assigned by your local cluster.

### MongoDB credentials

A sample Secret manifest is provided at:

```text
kubernetes/mongodb/mongo-secret.example.yml
```

It contains placeholders only. Create your own `mongo-secret.yml` with appropriate credentials for your environment before deploying MongoDB. Do not commit real credentials, tokens, or `.env` files to a public repository.

### Local environment

The manifests and scripts are intended to be used with a Kubernetes environment such as Minikube. Cluster IPs, NodePort reachability, storage behavior, and resource availability may differ between machines.

## Deployment Workflow

At a high level, the project workflow is:

1. Build Docker images for the backend and frontend.
2. Publish the images to GitHub Container Registry.
3. Configure application and database settings for the target environment.
4. Apply the Kubernetes manifests for MongoDB, backend, and frontend.
5. Install the monitoring stack using the provided Helm-based script.
6. Inspect Kubernetes resources and monitoring dashboards.

The manifests and scripts in this repository are provided as project artifacts. Review and adapt environment-specific values before running them in another cluster.

## What This Project Demonstrates

- Packaging a multi-service application with Docker.
- Deploying backend, frontend, and database workloads to Kubernetes.
- Using Kubernetes Deployments, Services, StatefulSets, ConfigMaps, Secrets, and persistent storage resources.
- Automating image build and publish workflows with CircleCI.
- Publishing container images to GHCR.
- Installing and exploring Prometheus and Grafana for monitoring.
- Organizing deployment manifests and operational evidence in a reproducible project repository.

## Attribution

The Karsa Jobs application is based on the project and learning materials provided by **Dicoding**. Please refer to the original course/project materials for the application source and its original licensing or attribution requirements.

This repository is a portfolio record of the deployment, containerization, CI/CD, Kubernetes configuration, and monitoring work associated with the project.

## Disclaimer

This repository is intended for learning and portfolio demonstration. Configuration values such as image tags, service endpoints, storage settings, and resource limits may need adjustment for a different environment. No production-readiness or security audit is implied.
