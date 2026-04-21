#!/bin/bash

s="nikhil challa"
l=${#s}

for ((i=0; i< l; i++));do
	c=${s:i:1}
	echo "$c"
done

