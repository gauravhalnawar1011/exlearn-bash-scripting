#!/bin/bash 
cmd=("$(pwd)" "$(ls)" "$(whoami)" "$HOME")

echo "the current wokring dir is : ${cmd[0]}"
echo "listing all the files : ${cmd[1]}"
echo "the current logged user is: ${cmd[2]}"
echo "the current user  ${cmd[2]} home dir is : ${cmd[3]}"
echo  "running all cmds together : ${cmd[@]}"


echo "runing using for the loop all cmd ==================================="
for cmd in "${cmd[@]}";do 
	echo "running all cmd : $cmd"
done
