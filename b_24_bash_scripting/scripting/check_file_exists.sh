#!/bin/bash 

FILE_NAME=/etc/passwd

if [ -e $FILE_NAME ] && [ -s $FILE_NAME ] ; then 
	echo "file exists on system here is file system : and file is not empty"
else
	echo "file doesnt not exists"
fi 
