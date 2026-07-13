#!/usr/bin/bash

letter_number=$1

if [ -z "$letter_number" ]
then
  echo "usage: $0 our input is empty"
fi

choices=("a" "b" "c" "d" "e" "f" "g" "h" "i" "j" "k" "l" "m" "n" "o" "p" "q" "r" "s" "t" "u" "v" "w" "x" "y" "z" "1" "2"
"3" "4" "5" "6" "7" "8" "9" "0" "-" "=" "+" "_" ")" "(" "*" "&" "^" "%" "$" "#" "@" "!" "," "." "/" "'" ":" ";" "<"
">" "?")
pass=""
for ((i=0; i<letter_number; i++));
do
  random_index=$((RANDOM % ${#choices[@]}))
  arr="${choices[$random_index]}"
  pass+="$arr"
done
echo $pass