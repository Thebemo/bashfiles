#!/bin/bash

arr=(exist.txt bang.txt peaceoutmofo.txt errorlog.txt whostheking.txt)

echo $(date) > found.txt
echo $(date) > notfound.txt

exists=0
donexists=0

for file in ${arr[@]}
do
	if [ -e $file ]; then
	echo "$file found :)" >> found.txt
	exists=$((exists+1))

	else
	echo "$file not found :(" >> notfound.txt
	donexists=$((donexists+1))
	fi

done

echo "Number of existing files found: $exists" >> found.txt
echo "Number of non-existing files not found: $donexists" >>notfound.txt


