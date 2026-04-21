#!/bin/bash

hello() {
	local s=$1
	echo "hello $s"
}

goodbye() {
	local s=$1
	echo "goodbye $s"
}

if (($# == 0)); then
	echo "name required!" >&2
	exit 1
fi
####
for name in "$@"; do
	case "$name" in
		n* | b*) hello " $name";;
		*) goodbye "$name" ;;
	esac

	#if [[ $name == d* ]]; then
	#	hello "$name"
	#elif [[ $name == b* ]];then
	#	hellow "$name"
	#else
	#	goodbye "$name"
	#fi
done

