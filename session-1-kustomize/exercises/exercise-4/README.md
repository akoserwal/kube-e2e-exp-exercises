# Exercise 4: Advanced Transformers and Reuse (Components)

**Objective**: Introduce reusable “platform defaults” via Kustomize components (labels/annotations/security defaults).

## Scenario

Multiple teams deploy services; you want consistent:

- recommended Kubernetes labels
- a “managed-by” annotation
- basic security defaults (non-root, seccomp)

Instead of copy/pasting those into every overlay, you’ll create a **component** and include it where needed.

## Steps

### Step 1: Inspect the component

```bash
ls components/standard/
cat components/standard/kustomization.yaml
```

### Step 2: Build dev overlay with the component enabled

```bash
kubectl kustomize overlays/dev/
```

Confirm labels/annotations/securityContext are present in the rendered output.

### Step 3: Apply and verify

```bash
kubectl apply -k overlays/dev/
kubectl get deploy -n dev dev-product-service -o yaml | grep -A3 "app.kubernetes.io"
```

### Step 4: Cleanup

```bash
kubectl delete -k overlays/dev/
```

## Senior notes

- Components are great for **cross-cutting concerns** (labels, PSA-friendly security defaults, scrape annotations).
- Don’t use components as a templating engine; keep them small and composable.
- If you’re doing this at scale, consider platform enforcement (Policy as Code) in addition to “best effort” components.


