# AI381 Lab 5 – Churn Prediction Service

## Project Overview
This project extends a machine learning churn prediction service with Kubernetes deployment and monitoring configurations.

## Application
- FastAPI prediction service.
- `/health`: application health endpoint.
- `/predict`: churn prediction endpoint.
- `/metrics`: Prometheus metrics endpoint.

## Kubernetes Files
The `deploy` directory contains:
- Namespace configuration.
- Deployment with two replicas.
- ClusterIP Service.
- Horizontal Pod Autoscaler.
- Kustomize configuration.

## Monitoring
The `monitoring` directory contains a Prometheus ServiceMonitor configuration.

## Cloud Cost Comparison
See `COST.md` for a qualitative comparison between Azure Kubernetes Service and Azure Container Apps.

## Important Notes
These files provide configuration artifacts. Kubernetes deployment, autoscaling, monitoring, and cloud deployment must be tested in their respective environments before being considered operational.
