#!/bin/bash

SHELL_NAME=/bin/bash 

if [ -x $SHELL_NAME ];then 
	echo "$SHELL_NAME exists on system"
else 
	echo "$SHELL_NAME shell is not present"
fi


