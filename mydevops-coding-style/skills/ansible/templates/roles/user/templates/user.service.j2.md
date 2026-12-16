# Template: user.service.j2

Example file to imitate. It is reference text and the plugin does not run it.

```
[Unit]
Description = User Service
[Service]
User=roboshop
Environment=MONGO=true
Environment=REDIS_URL='redis://{{ REDIS_HOST }}:6379'
Environment=MONGO_URL="mongodb://{{ MONGODB_HOST }}/users"
ExecStart=/bin/node /app/server.js
SyslogIdentifier=user

[Install]
WantedBy=multi-user.target
```
