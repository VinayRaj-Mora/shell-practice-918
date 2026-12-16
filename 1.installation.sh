#!/bin/bash

USERID=$(id -u)

if [ "$USERID" -ne 0 ]; then
    echo "Please run this script as the root user."
    exit 1
fi

VALIDATE(){
    if [ $1 -ne 0 ];then
        echo "Failed to install $2.Please check your network connection and try again."
        exit 1
    else
        echo "$2 installed successfully."
    fi 
}

dnf install mysql -y
VALIDATE $? "Mysql"


dnf install nginx -y
VALIDATE $? "Nginx"
