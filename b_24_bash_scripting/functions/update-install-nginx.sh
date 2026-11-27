#!/bin/bash 

sys_update(){
	sudo apt update 
}

nginx_install(){
	sudo apt install nginx -y 
	sudo systemctl start nginx 
	sudo systemctl enable nginx 
}

git_install(){
	sudo apt install git -y 
}


cmd=$1
echo "script called with arguments: $*"
shift # we shift the arguments so that the first argument is removed and the rest of the arguments are passed to the functions
echo "script shifted to arguments: $*"

case "$cmd" in
        update)
                sys_update "$@"
                ;;
        install-nginx)
                nginx_install "$@"
                ;;
        git_install)
                git_install "$@"
                ;;
        *)
                echo "unknown cmd: $cmd" >&2
                exit 1
                ;;
esac
