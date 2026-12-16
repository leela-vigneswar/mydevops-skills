#!/bin/bash

source ./common.sh
check_root

dnf install mysql-server -y &>> $LOGS_FILE
VALIDATE $? "Installing MySQL Server"

systemctl enable mysqld &>> $LOGS_FILE
systemctl start mysqld  &>> $LOGS_FILE
VALIDATE $? "Enable and start MySQL server"

if [ -z "$MYSQL_ROOT_PASSWORD" ]; then
    echo -e "$TIMESTAMP [ERROR] $R Please set MYSQL_ROOT_PASSWORD $N" | tee -a $LOGS_FILE
    exit 1
fi
mysql_secure_installation --set-root-pass "$MYSQL_ROOT_PASSWORD"
VALIDATE $? "Setting up root password"

print_total_time
