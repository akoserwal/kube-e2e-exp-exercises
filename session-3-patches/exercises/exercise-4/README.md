# Exercise 4: Kustomize + Helm integration (render local chart, then patch)

## Scenario

Your team installs apps via Helm charts, but your platform team needs to enforce cross-cutting defaults via Kustomize patches (labels, annotations, security defaults).

This exercise uses Kustomize’s `helmCharts` generator to render a **local** chart, then patches the output.

## Requirements

- `helm` must be installed and on `PATH`.

## Steps

```bash
cd session-3-patches/exercises/exercise-4
kustomize build . | head -n 80
kubectl apply -k .
kubectl get deploy -n dev -l app.kubernetes.io/name=cloudshop-lite -o yaml | grep -n "workshop.kube-e2e-exp" -A2
```


