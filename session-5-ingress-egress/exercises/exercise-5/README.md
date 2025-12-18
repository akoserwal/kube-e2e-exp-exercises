# Exercise 5: NetworkPolicies (egress) — default deny + allowlist

## Scenario

You want to reduce blast radius by allowing pods to reach only:

- DNS (kube-dns)
- a specific destination (PostgreSQL)

## Important note

NetworkPolicy enforcement depends on the CNI. Plain KIND may not enforce policies; use this to learn the *spec*, and see Session 5 theory for “how to make it real”.

## Steps

```bash
cd session-5-ingress-egress/exercises/exercise-5
kubectl create namespace dev --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n dev -f policies.yaml
kubectl get networkpolicy -n dev
```

See the capstone for a real example tied to an app:

- `final-integration/end-to-end/solution/app/overlays/dev/networkpolicy-*.yaml`


