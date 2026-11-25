#!/bin/bash 

read -p "Enter an Number to check +ve or -ve : " NUM 

if [ $NUM -ge 0 ]; then 
	echo "number is +ve " 
else 
	echo "number is -ve"
fi 
