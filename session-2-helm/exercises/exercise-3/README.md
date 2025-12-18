# Exercise 3: Chart dependencies (app + local PostgreSQL subchart)

## Scenario

Your app has an internal dependency (PostgreSQL). You want a single installable unit for dev environments.

This exercise uses a **local dependency** (vendored subchart) so it works offline.

## Steps

```bash
cd session-2-helm/exercises/exercise-3/cloudshop-with-db
helm lint .
helm install cloudshop . -n dev
kubectl get pods -n dev
kubectl get svc -n dev
```

## Notes

- `charts/postgresql-lite/` is vendored and intentionally uses `emptyDir` storage (workshop-friendly, non-durable).


