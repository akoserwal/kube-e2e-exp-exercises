# Exercise 1: Create and Install Your First Chart (CloudShop Lite)

## Scenario

You need to package a simple HTTP service (“cloudshop-lite”) so it can be installed repeatably across environments.

## Goal

- install a chart into `dev`
- verify the Service responds
- practice the “render → inspect → apply” workflow

## Steps

### 1) Create namespace

```bash
kubectl create namespace dev --dry-run=client -o yaml | kubectl apply -f -
```

### 2) Lint and render

```bash
cd session-2-helm/exercises/exercise-1/cloudshop-lite
helm lint .
helm template cloudshop . -n dev | head -n 80
```

### 3) Install

```bash
helm install cloudshop . -n dev
kubectl get pods -n dev -l app.kubernetes.io/name=cloudshop-lite
```

### 4) Test

```bash
kubectl port-forward -n dev svc/cloudshop-cloudshop-lite 8080:80
curl http://localhost:8080
```

### 5) Cleanup

```bash
helm uninstall cloudshop -n dev
```

## Senior notes

- Prefer `helm template` in CI to review rendered YAML.
- Keep chart interfaces stable: `values.yaml` is a public API.


