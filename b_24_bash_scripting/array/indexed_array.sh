#!/bin/bash

days=("Monday" "Tueday" "Wednsday" "Thursday" "Friday" "Saturday" "Sunday")

echo "the all element of array is: ${days[@]}"
echo "the 0 the index will have value : ${days[0]}"
echo "the 1 the index will have value : ${days[1]}"
echo "the 2 the index will have value : ${days[2]}"
echo "the 3 the index will have value : ${days[3]}"
echo "the 4 the index will have value : ${days[4]}"
echo "the 5 the index will have value : ${days[5]}"
echo "the 6 the index will have value : ${days[6]}"
echo "the array length is : ${#days[@]}"
echo "the all index number are : ${!days[@]}"
echo "the -1 array index : ${days[-1]}"
echo "the -2 array index : ${days[-2]}"
echo "the -3 array index : ${days[-3]}"
echo "the -4 array index : ${days[-4]}"
echo "the -5 array index : ${days[-5]}"
echo "the -6 array index : ${days[-6]}"
echo "the -7 array index : ${days[-7]}"
