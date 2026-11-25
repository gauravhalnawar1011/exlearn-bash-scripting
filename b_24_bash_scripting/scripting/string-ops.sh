#!/bin/bash 

QUOTES="Success is not final, failure is not fatal: it is the courage to continue that counts"
QUOTES2="Success consists of going from failure to failure without loss of enthusiasm"
NAME="GAURAV"

LENGTH=${#NAME}
	echo "the LENGTH OF NAME Var: $LENGTH"


echo "the todays quote is : $QUOTES"

REPLACE=${NAME/G/D}

echo "replaced NAME is : $REPLACE"

CAP=${QUOTES^^}
SMALL=${QUOTES,,}
REVERSE=$( echo "$QUOTES" | rev) 

CONCAT="$QUOTES $QUOTES2"

echo "the concat string is : $CONCAT"
echo "the string in reverse order: $REVERSE"
echo "the Quote in CAPITAL : $CAP"
echo "the quote is in small case: $SMALL"


trimmed=$(echo "   hello   " | xargs)
echo "Trimmed String: '$trimmed'"
