#!/bin/bash 

read -p "Enter An Table No : " TABLE_NO

for i in {1..10};do
	echo "$TABLE_NO X $i = $((TABLE_NO * i))"
done 
