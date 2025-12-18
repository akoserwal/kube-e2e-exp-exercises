# Exercise 4: OAuth2 proxy pattern (configuration exercise)

## Scenario

You need to protect an internal app with authentication at the edge using the “auth proxy” pattern:

Ingress → OAuth2 Proxy → App

## Important note

This is a **configuration exercise**. A real OAuth2 flow requires an external Identity Provider (GitHub/Google/Okta) and client credentials.

## What you will do

- deploy an `oauth2-proxy` Deployment + Service
- configure Ingress auth annotations to call it
- learn what values must be supplied for a real provider

## Steps

```bash
cd session-5-ingress-egress/exercises/exercise-4
kubectl create namespace dev --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n dev -f web.yaml
kubectl apply -n dev -f oauth2-proxy.yaml
kubectl apply -n dev -f ingress-auth.yaml
kubectl get pods -n dev -l app=oauth2-proxy
```

## What you must configure for a real IdP

- `OAUTH2_PROXY_CLIENT_ID`
- `OAUTH2_PROXY_CLIENT_SECRET`
- `OAUTH2_PROXY_COOKIE_SECRET` (32-byte base64)
- provider-specific issuer/redirect URLs


