
#!/bin/sh

filesdir=$1
searchstr=$2

echo $#
if [ "$#" -lt 2 ]; then
	echo "Two parameters required"
	return 1
fi

if [ ! -d "$filesdir" ]; then
	echo "Directory does not exist"
	return 1
fi

X=$(find $1 -type f | wc -l)
Y=$(grep -r $2 $1 | wc -l)

echo "The number of files are $X and the number of matching lines are $Y"
	
