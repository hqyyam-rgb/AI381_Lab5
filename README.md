# AI381 Churn Prediction API

## Project Overview
This project implements a production-oriented Machine Learning API for customer churn prediction.

It includes model artifacts, an API service, Docker configuration, Kubernetes deployment manifests, GitOps configuration, monitoring dashboards, and testing scripts.

## Project Structure
- `src/`: API and model training code.
- `artifacts/`: Model artifacts and metadata.
- `data/`: Reference and current datasets.
- `deploy/`: Kubernetes manifests.
- `argocd/`: Argo CD application configuration.
- `monitoring/`: Prometheus ServiceMonitor and Grafana dashboard.
- `scripts/`: Automation and data drift scripts.
- `tests/`: API, model, data, and load testing files.
- `COST.md`: Cloud deployment cost considerations.

## Main Components
- FastAPI-based churn prediction service.
- Docker-based application packaging.
- Kubernetes Deployment, Service, Namespace, and HPA manifests.
- Gateway API configuration.
- Argo CD GitOps application.
- Grafana dashboard with four monitoring panels.
- k6 load testing script.
- Evidently data drift reporting script.

## Local Development
Install dependencies:

```bash
pip install -r requirements.txt
```

Run the API:

```bash
uvicorn src.app.main:app --host 0.0.0.0 --port 8000
```

Run tests:

```bash
pytest -q
```

## Kubernetes Deployment
The Kubernetes manifests are located in `deploy/`.

The cluster, Gateway API implementation, and required monitoring and GitOps components must be installed and running before deployment.

## Monitoring and Testing
- Grafana dashboard: `monitoring/grafana-dashboard.json`
- k6 test: `tests/load-test.js`
- Data drift script: `scripts/drift_report.py`

## Important Status Note
The configuration files and scripts are included in the repository. Full Kubernetes deployment, monitoring integration, load testing, and drift report generation require runtime execution and verification.