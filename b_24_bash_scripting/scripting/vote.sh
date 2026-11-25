#!/bin/bash 

read -p "Enter an Age : " AGE

if [ $AGE -ge 18 ]; then

	echo "your eligible for the vote"
elif [ $AGE -lt 0 ]; then 
	echo "age can not be -ve"

else 
	echo "you not eligible for tge vote"
fi
