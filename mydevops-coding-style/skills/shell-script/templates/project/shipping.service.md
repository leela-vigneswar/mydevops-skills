# Template: project/shipping.service

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description=Shipping Service

[Service]
User=roboshop
Environment=CART_ENDPOINT=cart.YOUR_DOMAIN_NAME:8080
Environment=DB_HOST=mysql.YOUR_DOMAIN_NAME
ExecStart=/bin/java -jar /app/shipping.jar
SyslogIdentifier=shipping

[Install]
WantedBy=multi-user.target
```
