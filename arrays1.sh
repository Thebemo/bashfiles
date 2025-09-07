#!/bin/bash

echo "$(date)" >> errorlog.txt
echo "User: $(whoami)" >> errorlog.txt

marks=(854 922 760 101 456 -5)

sum=0
count=0
min=100
max=0

for mark in "${marks[@]}"
do
	if [ "$mark" -ge 0 ] && [ "$mark" -le 100 ]; then
	sum=$((sum + mark))
	count=$((count+1))

	if [ "$mark" -lt "$min" ]; then
	min="$mark"
	fi

	if [ "$mark" -gt "$max" ]; then
	max="$mark"
	fi

else

	echo "$(date +%T) arrays.sh Invalid mark: $mark" >> errorlog.txt
	echo "=======================================================" >> errorlog.txt
fi

done

if [ "$count" -gt 0 ]; then
	avg=$((sum / count))
	echo "Lowest mark: $min"
	echo "Highest mark: $max"
	echo "Average mark: $avg"
else

	echo "No valid marks provided."

fi

