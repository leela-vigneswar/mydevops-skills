# Template: project/user.service

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description = User Service
[Service]
User=roboshop
Environment=MONGO=true
Environment=REDIS_URL='redis://redis.YOUR_DOMAIN_NAME:6379'
Environment=MONGO_URL="mongodb://mongodb.YOUR_DOMAIN_NAME:27017/users"
ExecStart=/bin/node /app/server.js
SyslogIdentifier=user

[Install]
WantedBy=multi-user.target
```
