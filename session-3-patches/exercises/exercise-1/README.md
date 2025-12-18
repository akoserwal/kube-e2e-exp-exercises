# Exercise 1: Strategic Merge Patch (CloudShop Lite)

## Scenario

You need to change a Deployment’s resources and message in a specific environment without copying the full YAML.

## Steps

```bash
cd session-3-patches/exercises/exercise-1
kubectl kustomize .
kubectl apply -k .
kubectl get deploy -n dev -l app=cloudshop
```

## What to look for

- The patch changes only the fields it touches.
- List merges work by key (e.g., containers by `name`).


