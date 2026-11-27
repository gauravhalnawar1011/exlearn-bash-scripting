#!/bin/bash 

declare -A info=([name]="gaurav" [course]="devops_with_ai" [age]=25)

echo "my name is : ${info[name]}"
echo "i have an enrolled for the : ${info[course]}"
echo "and my age is : ${info[age]}"
