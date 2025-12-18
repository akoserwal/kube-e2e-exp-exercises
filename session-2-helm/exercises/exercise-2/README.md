# Exercise 2: Advanced templating (optional Ingress + env-specific values)

## Scenario

The same chart must support:

- `dev`: no Ingress, minimal resources
- `prod`: Ingress enabled + different message + higher resources

## Steps

```bash
cd session-2-helm/exercises/exercise-2/cloudshop-lite
helm lint .
helm template cloudshop . -f values-dev.yaml -n dev | head -n 120
helm template cloudshop . -f values-prod.yaml -n prod | head -n 160
```

Install both:

```bash
kubectl create namespace dev --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace prod --dry-run=client -o yaml | kubectl apply -f -

helm install cloudshop . -n dev -f values-dev.yaml
helm install cloudshop . -n prod -f values-prod.yaml
kubectl get ingress -n dev
kubectl get ingress -n prod
```

## Senior notes

- Values files are part of your “deployment interface” — treat them as contracts.
- Keep templates simple; move complex decisions into values shape.


