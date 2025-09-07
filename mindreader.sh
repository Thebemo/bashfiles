#!/bin/bash

echo "Welcome to the mind reader"

sleep 2

echo -n "Think of any number: " 

read num


echo -n "Analyzing brain waves"
for i in {1..5}; do
       echo -n "."
       sleep 1
done
echo

sleep 1

echo -n "Scanning memories"
for i in {1..5}; do
	echo -n "."
	sleep 1
done
echo

sleep 1 

echo -n "Calculating probabilities"
for i in {1..5}; do
	echo -n "."
	sleep 1
done
echo

sleep 1

echo -n "Decoding thoughts"
for i in {1..5}; do
	echo -n "."
	sleep 1
done
echo

sleep 2

echo "You are thinking of the number $num!"
