# Template: roles/rabbitmq/vars/main.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
MQ_USER: roboshop
MQ_PASSWORD: "{{ lookup('amazon.aws.aws_ssm', '/roboshop/' ~ env ~ '/rabbitmq_password', decrypt=True, region='<AWS_REGION>') }}"
```
