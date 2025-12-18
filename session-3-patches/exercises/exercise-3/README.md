# Exercise 3: Conditional patches (target by labelSelector)

## Scenario

You have two Deployments, but only one should be patched.

## Steps

```bash
cd session-3-patches/exercises/exercise-3
kubectl kustomize .
kubectl apply -k .
kubectl get deploy -n dev -o wide
```

Confirm only `cloudshop` got the patch.


