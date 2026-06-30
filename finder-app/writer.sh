#!/bin/sh

writefile=$1
writestr=$2


if [ "$#" -lt 2 ]; then
	print "This script requries two arguments"
	exit 1
fi

dirpath=$(dirname "$writefile")
mkdir -p $dirpath

> $1
echo $2 > $1


