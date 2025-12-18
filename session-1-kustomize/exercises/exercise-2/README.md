# Exercise 2: ConfigMap and Secret Generators

**Objective**: Use generators to create ConfigMaps/Secrets, and understand rollout + drift implications.

## Scenario

You’re deploying `product-service` and want:

- a **ConfigMap** generated from a file (`config.properties`)
- a **Secret** generated from literals or an env file
- a safe rollout when config changes (hash suffix)

## Steps

### Step 1: Inspect the base

```bash
ls base/
cat base/kustomization.yaml
```

### Step 2: Build the base and observe generated names

```bash
kubectl kustomize base/
```

Notice generated resource names like `product-config-<hash>` and `product-secrets-<hash>`.

### Step 3: Deploy to the dev overlay

```bash
kubectl apply -k overlays/dev/
kubectl get all -n dev
kubectl get configmap -n dev
kubectl get secret -n dev
```

### Step 4: Change configuration and confirm a rollout

Edit `overlays/dev/config.properties` (change `environment=...`) then:

```bash
kubectl apply -k overlays/dev/
kubectl rollout status deployment/dev-product-service -n dev
```

### Step 5: Cleanup

```bash
kubectl delete -k overlays/dev/
```

## Senior notes (why you should care)

- **Generated name hash is a feature**: it forces a clean rollout when configuration changes.
- **Secrets in Git**: for real systems, use External Secrets / SOPS / Vault rather than committing plaintext secrets.
- **Operational debugging**: `kubectl describe deploy ...` will show you which ConfigMap/Secret name the pod actually references.


