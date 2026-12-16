# Template: cart.service.j2

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description = Cart Service
[Service]
User=roboshop
Environment=REDIS_HOST={{ REDIS_HOST }}
Environment=CATALOGUE_HOST={{ CATALOGUE_HOST }}
Environment=CATALOGUE_PORT=80
ExecStart=/bin/node /app/server.js
SyslogIdentifier=cart

[Install]
WantedBy=multi-user.target
```
