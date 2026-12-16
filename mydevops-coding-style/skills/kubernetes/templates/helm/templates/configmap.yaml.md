# Template: configmap.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
apiVersion: v1
kind: ConfigMap
metadata:
  name: catalogue
  namespace: {{ .Values.namespace }}
data:
  MONGO: "true"
  MONGO_URL: {{ .Values.configmap.mongodbUrl }}
```
