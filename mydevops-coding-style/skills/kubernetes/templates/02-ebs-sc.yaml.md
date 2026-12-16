# Template: 02-ebs-sc.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: roboshop-ebs
provisioner: ebs.csi.aws.com
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
```
