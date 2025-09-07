#!/bin/bash -x

createUsername(){
fName=$1
lName=$2
id=$3

userName=${lName:0:2}${fName:0:2}${id:5}

echo "Username: $userName"
}

if [ $# -ne 3 ]; then
	echo "$(date) $USER " >> errorlog.txt
	echo "Usage: $0 <arg1> <arg2> <arg3>" >> errorlog.txt
	echo "============================================" >> errorlog.txt
	exit 1
fi

createUsername "$1" "$2" "$3"

