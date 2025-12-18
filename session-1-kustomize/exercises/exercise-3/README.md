# Exercise 3: Multi-Environment Deployment (dev/staging/prod)

**Objective**: Reuse a single base and deploy it to three environments with different scale + resource profiles.

## What you will practice

- Thin overlays (replicas/resources/config)
- Environment naming conventions
- Auditing diffs via `kustomize build`

## Steps

### Step 1: Compare overlays

```bash
diff -u overlays/dev/kustomization.yaml overlays/staging/kustomization.yaml || true
diff -u overlays/staging/kustomization.yaml overlays/prod/kustomization.yaml || true
```

### Step 2: Build and apply each environment

```bash
kubectl apply -k overlays/dev/
kubectl apply -k overlays/staging/
kubectl apply -k overlays/prod/
```

### Step 3: Verify

```bash
kubectl get deploy -n dev
kubectl get deploy -n staging
kubectl get deploy -n prod
```

### Step 4: Cleanup

```bash
kubectl delete -k overlays/dev/
kubectl delete -k overlays/staging/
kubectl delete -k overlays/prod/
```

## Senior notes

- **Namespace as environment** is common for workshops, but in production it’s a deliberate multi-tenancy choice.
- **Keep overlays small**: if your prod overlay is 300 lines, you’re probably forking the base.
- **Prefer “policy” to “per-app duplication”**: common labels/PSA/security settings often belong in platform defaults or shared components.


