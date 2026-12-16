# Template: helm/values.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
configmap:
  mongodbUrl: "mongodb://mongodb:27017/catalogue"
deployment:
  imageRepo: <AWS_ACCOUNT_ID>.dkr.ecr.<AWS_REGION>.amazonaws.com/roboshop/catalogue
  imageVersion: latest
hpa:
  cpuPercentage: 80
```
