# Template: roles/shipping/vars/main.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
mysql_login_user: root
mysql_root_password: "{{ lookup('amazon.aws.aws_ssm', '/roboshop/' ~ env ~ '/mysql_root_password', decrypt=True, region='<AWS_REGION>') }}"
```
