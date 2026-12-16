# Template: project/payment.service

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description=Payment Service

[Service]
User=root
WorkingDirectory=/app
Environment=CART_HOST=cart.YOUR_DOMAIN_NAME
Environment=CART_PORT=8080
Environment=USER_HOST=user.YOUR_DOMAIN_NAME
Environment=USER_PORT=8080
Environment=AMQP_HOST=rabbitmq.YOUR_DOMAIN_NAME
Environment=AMQP_USER=roboshop
Environment=AMQP_PASS=YOUR_RABBITMQ_PASSWORD

ExecStart=/usr/local/bin/uwsgi --ini payment.ini
ExecStop=/bin/kill -9 $MAINPID
SyslogIdentifier=payment

[Install]
WantedBy=multi-user.target
```
