# Template: project/cart.service

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description = Cart Service
[Service]
User=roboshop
Environment=REDIS_HOST=redis.YOUR_DOMAIN_NAME
Environment=CATALOGUE_HOST=catalogue.YOUR_DOMAIN_NAME
Environment=CATALOGUE_PORT=8080
ExecStart=/bin/node /app/server.js
SyslogIdentifier=cart

[Install]
WantedBy=multi-user.target
```
