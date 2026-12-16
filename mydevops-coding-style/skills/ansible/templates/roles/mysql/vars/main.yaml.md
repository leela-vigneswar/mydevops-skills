# Template: roles/mysql/vars/main.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
mysql_root_password: "{{ lookup('amazon.aws.aws_ssm', '/roboshop/' ~ env ~ '/mysql_root_password', decrypt=True, region='<AWS_REGION>' ) }}"
```
