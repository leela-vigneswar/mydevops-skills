# Template: argocd/applications/roboshop-dev/01-namespace.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
apiVersion: v1
kind: Namespace
metadata:
  name: roboshop-dev
  annotations:
    argocd.argoproj.io/sync-wave: "-1"
  labels:
    environment: dev
    project: roboshop
    purpose: poc
```
