# Exercise 3: TLS on Ingress (self-signed, local dev)

## Scenario

You need HTTPS locally. In production you’d automate certs with cert-manager, but here we use a self-signed cert.

## Steps

### 1) Create a self-signed certificate

```bash
mkdir -p /tmp/cloudshop-tls
openssl req -x509 -nodes -newkey rsa:2048 \
  -keyout /tmp/cloudshop-tls/tls.key \
  -out /tmp/cloudshop-tls/tls.crt \
  -days 365 \
  -subj "/CN=cloudshop.local"
```

### 2) Create the TLS secret

```bash
kubectl create namespace dev --dry-run=client -o yaml | kubectl apply -f -
kubectl -n dev create secret tls cloudshop-tls \
  --cert=/tmp/cloudshop-tls/tls.crt \
  --key=/tmp/cloudshop-tls/tls.key
```

### 3) Apply sample workload + TLS ingress

```bash
cd session-5-ingress-egress/exercises/exercise-3
kubectl apply -n dev -f app.yaml
kubectl apply -n dev -f ingress-tls.yaml
kubectl get ingress -n dev
```

Local host routing:

```bash
echo "127.0.0.1 cloudshop.local" | sudo tee -a /etc/hosts
curl -k https://cloudshop.local/
```


