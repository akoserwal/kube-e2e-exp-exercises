# Exercise 4: Shared process namespace (debugging multi-container pods)

## Scenario

You need to debug a pod where the main container doesn’t have a shell/tools. A debug sidecar can inspect the main container process tree if the pod enables shared process namespace.

## Steps

```bash
kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n monitoring -f deployment.yaml
kubectl get pod -n monitoring -l app=pshare
```

Exec into the debug container and list processes:

```bash
kubectl exec -n monitoring -it deploy/pshare -c debug -- ps aux
```

You should see the main container process as well.

Cleanup:

```bash
kubectl delete -n monitoring -f deployment.yaml
```


