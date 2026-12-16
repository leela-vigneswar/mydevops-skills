# Template: project/08-shipping.sh

Example file to imitate. It is reference text and the plugin does not run it.

```
#!/bin/bash

app_name=shipping
MYSQL_HOST=mysql.YOUR_DOMAIN_NAME
source ./common.sh
check_root

app_setup
java_setup
systemd_setup

read -r -s -p "Enter MySQL root password: " MYSQL_ROOT_PASSWORD
echo
dnf install mysql -y &>>$LOGS_FILE
VALIDATE $? "Installing MySQL client"

mysql -h $MYSQL_HOST -u root -p"$MYSQL_ROOT_PASSWORD" -e "use cities" &>>$LOGS_FILE
if [ $? -ne 0 ]; then
    mysql -h $MYSQL_HOST -uroot -p"$MYSQL_ROOT_PASSWORD" < /app/db/schema.sql &>>$LOGS_FILE
    mysql -h $MYSQL_HOST -uroot -p"$MYSQL_ROOT_PASSWORD" < /app/db/app-user.sql &>>$LOGS_FILE
    mysql -h $MYSQL_HOST -uroot -p"$MYSQL_ROOT_PASSWORD" < /app/db/master-data.sql &>>$LOGS_FILE
    VALIDATE $? "Data loaded"
else
    echo -e "Data already loaded ... $Y SKIPPING $N"
fi

app_restart
print_total_time
```
