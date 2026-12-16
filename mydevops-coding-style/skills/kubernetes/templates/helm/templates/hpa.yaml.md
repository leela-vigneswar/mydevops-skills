# Template: hpa.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
---
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: catalogue
  namespace: {{ .Values.namespace }}
  labels:
    project: roboshop
    tier: backend
    component: catalogue
spec:
  # deployment reference
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: catalogue
  minReplicas: 1
  maxReplicas: 10
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        type: Utilization
        averageUtilization: {{ .Values.hpa.cpuPercentage }}
```
