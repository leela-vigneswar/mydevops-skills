# Template: project/04-rabbitmq.sh

Example file to imitate. It is reference text and the plugin does not run it.

```
#!/bin/bash

source ./common.sh
check_root

cp rabbitmq.repo /etc/yum.repos.d/rabbitmq.repo
VALIDATE $? "Adding rabbitmq repo"

dnf install rabbitmq-server -y &>> $LOGS_FILE
VALIDATE $? "Installing rabbitmq server"

systemctl enable rabbitmq-server &>> $LOGS_FILE
systemctl start rabbitmq-server &>> $LOGS_FILE
VALIDATE $? "Enabling and starting rabbitmq server"

read -r -s -p "Enter RabbitMQ password: " RABBITMQ_PASSWORD
echo
rabbitmqctl add_user roboshop "$RABBITMQ_PASSWORD" &>> $LOGS_FILE
rabbitmqctl set_permissions -p / roboshop ".*" ".*" ".*" &>> $LOGS_FILE
VALIDATE $? "setting up username and password"

print_total_time
```
