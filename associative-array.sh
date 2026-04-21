#!/bin/bash

declare -A shells
while IFS=: read -r name pass uid gid gecos home shell; do
	#echo "found user $name"
	#continue

	if [[ $name == '#'* ]]; then
		continue
	fi

	shells[$name]=$shell
done < /etc/passwd

declare -p shells
echo "Nikil has the shell: ${shells[nikhil]}"

