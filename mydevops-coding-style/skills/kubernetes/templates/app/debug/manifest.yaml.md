# Template: app/debug/manifest.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
apiVersion: v1
kind: Pod
metadata:
  name: debug # pod name
  namespace: roboshop
  labels:
    project: roboshop
    environment: dev
    purpose: debug
spec:
  containers:
  - name: debug # container name
    image: <DOCKER_REPO>/debug:4.0.0 # by default it will get from docker hub
    
```
