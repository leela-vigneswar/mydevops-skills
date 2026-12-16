# Template: shipping.service.j2

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description=Shipping Service

[Service]
User=roboshop
Environment=CART_ENDPOINT={{ CART_HOST }}:80
Environment=DB_HOST={{ MYSQL_HOST }}
ExecStart=/bin/java -jar /app/shipping.jar
SyslogIdentifier=shipping

[Install]
WantedBy=multi-user.target
```
