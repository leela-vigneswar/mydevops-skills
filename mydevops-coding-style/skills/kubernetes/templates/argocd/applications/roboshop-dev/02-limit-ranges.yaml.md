# Template: argocd/applications/roboshop-dev/02-limit-ranges.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
apiVersion: v1
kind: LimitRange
metadata:
  name: core-resource-limits
  namespace: roboshop-dev  # Apply to this specific namespace
spec:
  limits:
    - type: Container
      default:                 # Injected if a user leaves limits blank
        cpu: "150m"
        memory: "256Mi"
      defaultRequest:          # Injected if a user leaves requests blank
        cpu: "100m"
        memory: "128Mi"
      max:                     # Blocked if a container requests higher than this
        cpu: "520m"
        memory: "768Mi"
      min:                     # Blocked if a container requests lower than this
        cpu: "50m"
        memory: "64Mi"
```
