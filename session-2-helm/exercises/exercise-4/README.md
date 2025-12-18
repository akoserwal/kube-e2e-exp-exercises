# Exercise 4: Helm hooks (pre-install Job)

## Scenario

Your chart needs a one-time “setup step” before the main workload is installed (for example: DB migration).

In this workshop, we simulate it with a Job that prints a message.

## Steps

```bash
cd session-2-helm/exercises/exercise-4/cloudshop-hooks
helm lint .
helm install cloudshop . -n dev
kubectl get jobs -n dev
kubectl logs -n dev job/cloudshop-preinstall
```

Cleanup:

```bash
helm uninstall cloudshop -n dev
```

## Senior notes

- Hooks are powerful but can surprise GitOps workflows (controllers may not execute hooks the way `helm` does).
- Treat hooks as operational code: keep them simple and observable.


