#!/bin/bash 


WORK_DIR=$(pwd)
echo "current user home Dir is: $HOME"
echo "current working Dir is: $WORK_DIR"
echo "the current logged used is: $(whoami)"
echo "the current logged user is: $USER"
echo "the list of all files : $(ls -a)"
echo "the current dir sub directoried: $(ls -ld)"
echo "the current script using PID: $$"
