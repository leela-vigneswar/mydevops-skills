# Template: payment.service.j2

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description=Payment Service

[Service]
User=root
WorkingDirectory=/app
Environment=CART_HOST={{ CART_HOST }}
Environment=CART_PORT=80
Environment=USER_HOST={{ USER_HOST }}
Environment=USER_PORT=80
Environment=AMQP_HOST={{ RABBITMQ_HOST }}
Environment=AMQP_USER=roboshop
Environment=AMQP_PASS={{ lookup('amazon.aws.aws_ssm', '/roboshop/' ~ env ~ '/rabbitmq_password', decrypt=True, region='<AWS_REGION>') }}

ExecStart=/usr/local/bin/uwsgi --ini payment.ini
ExecStop=/bin/kill -9 $MAINPID
SyslogIdentifier=payment

[Install]
WantedBy=multi-user.target
```
