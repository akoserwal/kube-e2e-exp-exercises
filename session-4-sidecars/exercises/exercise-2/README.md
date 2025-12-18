# Exercise 2: Logging sidecar (Fluentd tail → stdout)

## Scenario

Your app writes logs to a file. You need to ship logs without changing the app by running a Fluentd sidecar that tails the file and prints it to stdout.

## Steps

```bash
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n monitoring -f deployment.yaml
kubectl get pods -n monitoring -l app=log-app
kubectl logs -n monitoring -l app=log-app -c fluentd --tail=20
```

Cleanup:

```bash
kubectl delete -n monitoring -f deployment.yaml
```


