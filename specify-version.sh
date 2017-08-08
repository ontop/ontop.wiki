#!/bin/bash  

# change separator to handle space in filenames
SAVEIFS=$IFS
IFS=$(echo -en "\n\b")

l1="''valid for Ontop Version 1''"
l2="_valid for Ontop Version 1_"
re1="^[^_].*\.mediawiki$"
re2="^[^_].*\.md$"

for f in *; do
if [[ $f =~ $re1 ]]; then
	echo -e "$l1\n\n$( cat $f )" > $f
elif [[ $f =~ $re2 ]]; then
	echo -e "$l2\n\n$( cat $f )" > $f
fi
done


# restore separators
IFS=$SAVEIFS
