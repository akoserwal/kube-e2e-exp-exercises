# Exercise 1: Prometheus Metrics Sidecar

**Objective**: Deploy an application with a Prometheus metrics exporter sidecar.

**Duration**: 30 minutes

## Scenario

You have a web application that writes metrics to a local file. You need to expose these metrics in Prometheus format without modifying the application code. You'll use a sidecar container to read the metrics file and expose it on a metrics endpoint.

## Architecture

```
┌───────────────────────────────────────────┐
│              Pod: web-app                 │
│                                           │
│  ┌─────────────────┐  ┌────────────────┐ │
│  │  Web Container  │  │ Metrics Sidecar│ │
│  │                 │  │                │ │
│  │  - Serves :8080 │  │  - Reads file  │ │
│  │  - Writes to    │  │  - Exposes     │ │
│  │    /metrics/    │  │    :9090/      │ │
│  │    data.prom    │  │    metrics     │ │
│  └────────┬────────┘  └───────┬────────┘ │
│           │                   │          │
│           │   Shared Volume   │          │
│           └─────────┬─────────┘          │
│                     │                    │
│            ┌────────▼─────────┐          │
│            │  /metrics (emptyDir)        │
│            │  - data.prom     │          │
│            └──────────────────┘          │
└───────────────────────────────────────────┘
```

## Files Overview

- `deployment.yaml`: Multi-container deployment
- `service.yaml`: Exposes both web and metrics ports
- `servicemonitor.yaml`: Prometheus ServiceMonitor (optional)
- `test-metrics.sh`: Script to verify metrics

## Steps

### Step 1: Examine the Deployment

Review the deployment manifest:

```bash
cat deployment.yaml
```

**Key points to notice**:
- Two containers in the pod
- Shared volume mounted in both containers
- Different ports for web and metrics

### Step 2: Understand the Metrics Flow

The application container writes metrics to `/metrics/data.prom`:
```
# HELP http_requests_total Total HTTP requests
# TYPE http_requests_total counter
http_requests_total{method="GET",path="/"} 1234
```

The sidecar container:
1. Reads from `/metrics/data.prom`
2. Serves it on `http://localhost:9090/metrics`

### Step 3: Deploy the Application

```bash
kubectl create namespace monitoring
kubectl apply -f deployment.yaml -n monitoring
kubectl apply -f service.yaml -n monitoring
```

### Step 4: Verify Both Containers are Running

```bash
kubectl get pods -n monitoring
kubectl describe pod -n monitoring -l app=web-app
```

You should see:
```
Containers:
  web:
    State: Running
  metrics-exporter:
    State: Running
```

### Step 5: Check Logs from Each Container

```bash
# Web container logs
kubectl logs -n monitoring -l app=web-app -c web

# Metrics sidecar logs
kubectl logs -n monitoring -l app=web-app -c metrics-exporter
```

### Step 6: Generate Some Traffic

Port-forward to the web application:

```bash
kubectl port-forward -n monitoring svc/web-app 8080:80
```

In another terminal, generate requests:

```bash
for i in {1..20}; do
  curl http://localhost:8080
  sleep 1
done
```

### Step 7: Access Metrics Endpoint

Port-forward to the metrics port:

```bash
kubectl port-forward -n monitoring svc/web-app 9090:9090
```

Fetch metrics:

```bash
curl http://localhost:9090/metrics
```

You should see Prometheus-formatted metrics including your application metrics.

### Step 8: Verify Volume Sharing

Exec into the pod and check the shared volume:

```bash
# List files in the shared volume from web container
kubectl exec -n monitoring -it deploy/web-app -c web -- ls -la /metrics

# Read the metrics file
kubectl exec -n monitoring -it deploy/web-app -c web -- cat /metrics/data.prom

# Same from metrics-exporter container
kubectl exec -n monitoring -it deploy/web-app -c metrics-exporter -- cat /metrics/data.prom
```

Both containers should see the same files.

### Step 9: Monitor Resource Usage

Check resource consumption of each container:

```bash
kubectl top pod -n monitoring

# Detailed view
kubectl describe pod -n monitoring -l app=web-app | grep -A 5 "Requests\|Limits"
```

### Step 10: (Optional) Deploy Prometheus

If you want to scrape these metrics:

```bash
# Install Prometheus using Helm
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

helm install prometheus prometheus-community/kube-prometheus-stack \
  -n monitoring \
  --set prometheus.prometheusSpec.serviceMonitorSelectorNilUsesHelmValues=false
```

Apply the ServiceMonitor:

```bash
kubectl apply -f servicemonitor.yaml -n monitoring
```

Access Prometheus UI:

```bash
kubectl port-forward -n monitoring svc/prometheus-kube-prometheus-prometheus 9091:9090
```

Visit `http://localhost:9091` and search for your custom metrics.

## Expected Outcome

After completing this exercise, you should have:
- A running pod with two containers
- Web application accessible on port 8080
- Metrics endpoint accessible on port 9090
- Understanding of volume sharing between containers
- Verified that metrics are being scraped

## Verification Checklist

- [ ] Pod has 2/2 containers running
- [ ] Web service responds on port 8080
- [ ] Metrics endpoint returns Prometheus format on port 9090
- [ ] Shared volume is accessible from both containers
- [ ] Custom application metrics appear in the output
- [ ] Resource limits are enforced for both containers

## Troubleshooting

**Issue**: Metrics container can't find the file

```bash
# Check if volume is mounted
kubectl describe pod -n monitoring -l app=web-app | grep -A 3 "Mounts:"

# Verify permissions
kubectl exec -n monitoring deploy/web-app -c web -- ls -la /metrics
```

**Issue**: Metrics endpoint returns 404

```bash
# Check metrics-exporter logs
kubectl logs -n monitoring -l app=web-app -c metrics-exporter

# Verify the sidecar is running
kubectl get pod -n monitoring -l app=web-app -o jsonpath='{.items[0].status.containerStatuses[*].name}'
```

**Issue**: Pod stuck in Pending

```bash
# Check events
kubectl describe pod -n monitoring -l app=web-app

# Common causes:
# - Insufficient resources
# - Image pull errors
```

## Cleanup

```bash
kubectl delete -f deployment.yaml -n monitoring
kubectl delete -f service.yaml -n monitoring
kubectl delete -f servicemonitor.yaml -n monitoring
# Optionally delete namespace
# kubectl delete namespace monitoring
```

## Key Takeaways

1. **Sidecar Pattern**: Helper containers run alongside main application
2. **Volume Sharing**: `emptyDir` enables file sharing between containers
3. **Network Sharing**: Both containers share localhost
4. **Resource Isolation**: Each container has its own resource limits
5. **Independent Logging**: Each container logs separately
6. **Zero Application Changes**: Metrics added without modifying app code

## Bonus Challenges

1. **Add Health Checks**: Add liveness and readiness probes for both containers
2. **Multiple Metrics Files**: Modify to aggregate metrics from multiple files
3. **Custom Metrics**: Add more application metrics to track
4. **Alerts**: Create Prometheus alerting rules based on your metrics
5. **Dashboard**: Create a Grafana dashboard to visualize metrics

## Next Exercise

Exercise 2: Logging Sidecar with Fluentd - Collect and forward application logs.
