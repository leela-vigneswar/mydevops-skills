# Template: project/03-mysql.sh

Example file to imitate. It is reference text and the plugin does not run it.

```
#!/bin/bash

source ./common.sh
check_root

dnf install mysql-server -y &>> $LOGS_FILE
VALIDATE $? "Installing MySQL Server"

systemctl enable mysqld &>> $LOGS_FILE
systemctl start mysqld  &>> $LOGS_FILE
VALIDATE $? "Enable and start MySQL server"

read -r -s -p "Enter MySQL root password: " MYSQL_ROOT_PASSWORD
echo
mysql_secure_installation --set-root-pass "$MYSQL_ROOT_PASSWORD"
VALIDATE $? "Setting up root password"

print_total_time
```
