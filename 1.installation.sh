#!/bin/bash

USERID=$(id -u)

if [ "$USERID" -ne 0 ]; then
    echo "Please run this script as the root user."
    exit 1
fi

dnf install gitt -y

if [ $? -ne 0 ];then
    echo "Failed to install git.Please check your network connection and try again."
    exit 1
else
    echo "Git installed successfully."
fi 