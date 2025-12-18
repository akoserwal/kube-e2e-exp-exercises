# Exercise 2: Path-based routing (two backends)

## Scenario

You have two internal services:

- `/` → `web`
- `/api` → `api`

## Steps

```bash
cd session-5-ingress-egress/exercises/exercise-2
kubectl create namespace dev --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n dev -f web.yaml
kubectl apply -n dev -f api.yaml
kubectl apply -n dev -f ingress.yaml
kubectl get ingress -n dev
```

For local testing:

```bash
echo "127.0.0.1 cloudshop.local" | sudo tee -a /etc/hosts
curl http://cloudshop.local/
curl http://cloudshop.local/api
```


