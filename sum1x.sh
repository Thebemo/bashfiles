#!/bin/bash

echo -n "Enter a number: "

read x

let val=0

for (( i=1 ; $i<=$x ; i=$i+1 ))
do
	let val=$val+i
done
echo "Sum of the first $x numbers is: $val"
