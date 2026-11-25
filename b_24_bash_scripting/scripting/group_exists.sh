#!/bin/bash 
read -p "ENTER AN USERNAME TO CHECK : " USER_NAME 
read -p "ENTER AN GROUPNAME to CHECK: " GROUP_NAME

if id "$USER_NAME" >/dev/null && id "$GROUP_NAME" >/dev/null   ; then 
	echo "user $USER_NAME is exists"
	echo "group $GROUP_NAME is also exists"
else 
	echo "user $USER_NAME is not exits"
fi
