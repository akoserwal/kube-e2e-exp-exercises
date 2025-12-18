# Exercise 3: Multi-sidecar pod (metrics + logs)

## Scenario

You need both:

- a metrics sidecar (file → `/metrics`)
- a logging sidecar (tail logs → stdout)

…without changing the “app” beyond writing to shared volumes.

## Steps

```bash
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n monitoring -f deployment.yaml
kubectl apply -n monitoring -f service.yaml

kubectl get pods -n monitoring -l app=multi-sidecar
kubectl port-forward -n monitoring svc/multi-sidecar 9090:9090
curl http://localhost:9090/metrics

kubectl logs -n monitoring -l app=multi-sidecar -c fluentd --tail=20
```

Cleanup:

```bash
kubectl delete -n monitoring -f service.yaml
kubectl delete -n monitoring -f deployment.yaml
```


