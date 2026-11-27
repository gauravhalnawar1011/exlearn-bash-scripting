#!/bin/bash 

FILE_PATH=./file.txt
#IFS=$'\n'

for FILE in "$(cat $FILE_PATH)";do 
	echo "$FILE"
done
