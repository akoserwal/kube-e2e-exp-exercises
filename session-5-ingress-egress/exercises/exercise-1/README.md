# Exercise 1: Install ingress-nginx on KIND

## Goal

Install NGINX Ingress Controller and verify it is ready.

## Steps

```bash
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=90s
kubectl get pods -n ingress-nginx
```

## Notes

- KIND exposes controller ports 80/443 via `scripts/setup-cluster.sh`.


