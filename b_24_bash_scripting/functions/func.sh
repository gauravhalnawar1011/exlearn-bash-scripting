#!/bin/bash 

greet(){
	echo "hello Good evening All!"
}

welcome(){
	greet 
	echo "welcome to exlearn tech cloud with devops and AI class"
}

current_user(){
	echo "the current logged user is : $(whoami)"
}


current_dir(){
	echo "current working DIR is : $(pwd)"
}


current_shell(){
	echo "the current user using : $SHELL"
}


checking_avilable_shells(){
	echo "the avilable shells list are: $(cat /etc/shells)"
}


cmd=$1
echo "script called with arguments: $*"
shift # we shift the arguments so that the first argument is removed and the rest of the arguments are passed to the functions
echo "script shifted to arguments: $*"

case "$cmd" in
        wel)
                welcome "$@"
                ;;
        check_shell)
                checking_avilable_shells "$@"
                ;;
        *)
                echo "unknown cmd: $cmd" >&2
                exit 1
                ;;
esac
