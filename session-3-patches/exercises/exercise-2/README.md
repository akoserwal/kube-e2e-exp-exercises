# Exercise 2: JSON Patch (RFC 6902) — remove + replace

## Scenario

You need to remove a field reliably and make a precise change without relying on strategic merge semantics.

## Steps

```bash
cd session-3-patches/exercises/exercise-2
kubectl kustomize .
kubectl apply -k .
kubectl get deploy -n dev cloudshop -o yaml | grep -n "resources" -A6
```

## What to look for

- A `remove` operation deletes a field cleanly.
- A `replace` operation changes exactly one field.


