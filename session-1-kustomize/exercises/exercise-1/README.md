# Exercise 1: Basic Base and Overlay

**Objective**: Create a base configuration for a simple web application and customize it for a dev environment.

## Scenario

You're deploying a "product-service" microservice. You need to:
1. Create a base deployment and service
2. Create a dev overlay that customizes the configuration

## Steps

### Step 1: Examine the Base Configuration

The base configuration is in the `base/` directory. Take a look at the files:

```bash
ls base/
cat base/deployment.yaml
cat base/service.yaml
cat base/kustomization.yaml
```

**Questions to consider**:
- What container image is being used?
- How many replicas are configured?
- What resources are requested?

### Step 2: Understand the Base Kustomization

The `base/kustomization.yaml` declares which resources to include:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization

resources:
- deployment.yaml
- service.yaml
```

### Step 3: Build the Base

See what Kustomize generates from the base:

```bash
kubectl kustomize base/
```

This shows the final YAML that would be applied to Kubernetes.

### Step 4: Create Dev Overlay

Navigate to the dev overlay:

```bash
cd overlays/dev
cat kustomization.yaml
```

The dev overlay:
- References the base
- Adds a namespace
- Adds labels
- Customizes the replica count

### Step 5: Build the Dev Overlay

```bash
kubectl kustomize overlays/dev/
```

**Compare** the output with the base output. What changed?

### Step 6: Apply to Cluster

Apply the dev configuration to your cluster:

```bash
kubectl apply -k overlays/dev/
```

### Step 7: Verify Deployment

Check that resources were created:

```bash
kubectl get all -n dev
kubectl get deployment dev-product-service -n dev -o yaml | grep -A 5 "labels:"
```

### Step 8: Test the Service

Port-forward to test the service:

```bash
kubectl port-forward -n dev svc/dev-product-service 8080:80
```

In another terminal:
```bash
curl http://localhost:8080
```

### Step 9: Inspect Generated ConfigMap

The dev overlay generates a ConfigMap. View it:

```bash
kubectl get configmap -n dev
# Note: generators add a hash suffix. Grab the generated name:
kubectl describe configmap -n dev "$(kubectl get configmap -n dev -o name | grep dev-product-config | head -n 1 | sed 's|configmap/||')"
```

### Step 10: Update and Redeploy

Modify `overlays/dev/config.properties`:
- Change `environment=development` to `environment=dev-local`

Apply the changes:

```bash
kubectl apply -k overlays/dev/
```

Notice the ConfigMap hash changed (Kustomize adds a hash suffix for automatic rollout).

### Step 11: Cleanup

```bash
kubectl delete -k overlays/dev/
```

## Expected Outcome

After completing this exercise, you should have:
- Deployed a base application using Kustomize
- Applied environment-specific customizations
- Generated a ConfigMap from a properties file
- Understood how Kustomize transforms base resources

## Troubleshooting

**Issue**: Resources not created in the dev namespace
- **Solution**: Verify `namespace: dev` is in `overlays/dev/kustomization.yaml`

**Issue**: ConfigMap not found
- **Solution**: Check the configMapGenerator in the kustomization file

**Issue**: Port-forward fails
- **Solution**: Ensure the service is running: `kubectl get svc -n dev`

## Key Takeaways

1. Kustomize builds on base configurations without modifying them
2. Overlays add environment-specific customizations
3. ConfigMaps can be generated from files with automatic hash suffixes
4. The same base can be used for multiple environments

## Next Exercise

Exercise 2: ConfigMap and Secret Generators
