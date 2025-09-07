#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "Üsage: $0 <grade>"
	exit 1
fi

grade(){
mark=$1

if [ $mark -ge 80 ] && [ $mark -le 100 ]; then
	echo "A"
elif [ $mark -ge 70 ]; then
	echo "B"
elif [ $mark -ge 60 ]; then
	echo "C"
elif [ $mark -ge 50 ]; then
	echo "D"
elif [ $mark -ge 40 ]; then
	echo "E"
elif [ $mark -ge 0 ]; then
	echo "F"
else
	echo "Invalid input lil bro"
fi
}

grade $1
