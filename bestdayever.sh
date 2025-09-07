#!/bin/bash

#echo "wat is your name? 

#read name

name=$1 #reads the name immediately when running the script

user=$(whoami)
date=$(date)
whereami=$(pwd)

echo "Good Morning $name!!"

sleep 1

echo "You're looking good today $name!!"

sleep 1

echo "You have the best beard I've ever seen $name!!"

sleep 2

echo "You are logged in as $user and you in the directory $whereami."
echo "Also today is: $date"
