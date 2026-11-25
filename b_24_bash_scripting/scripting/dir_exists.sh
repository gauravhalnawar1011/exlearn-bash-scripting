#!/bin/bash 

DIR_NAME=./etc

if [ -d $DIR_NAME ]; then 
	echo "DIR exists on this system"
else 
	echo "DIR does not exit:s"
fi

