#!/bin/bash

USERID=$(id -u)

if [ "$USERID" -ne 0 ]; then
    echo "Please run this script as the root user."
    exit 1
fi


dnf install mysql -y

if [ $? -ne 0 ];then
    echo "Failed to install MySQL.Please check your network connection and try again."
    exit 1
else
    echo "MySQL installed successfully."
fi 

dnf install nginx -y

if [ $? -ne 0 ];then
    echo "Failed to install Nginx.Please check your network connection and try again."
    exit 1
else
    echo "Nginx installed successfully."
fi 