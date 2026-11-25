#!/bin/bash

read -p "Enter an NUM1 value: " NUM1
read -p "Enter an NUM2 value : " NUM2

echo "$NUM1 + $NUM2 = $(( NUM1 + NUM2))"
echo "$NUM1 - $NUM2 = $(( NUM1 - NUM2))"
echo "$NUM1 X $NUM2 = $(( NUM1 * NUM2))"
echo "$NUM1 / $NUM2 = $(( NUM1 / NUM2))"
