#!/usr/bin/bash

target_number="$(( RANDOM % 100 + 1 ))"

for i in 1 2 3 4 5 6 7 8 9 10;
do
  read -p "enter you guess: " guess
  if [ $guess -lt $target_number ]
  then
    echo " too small"
  fi
  if [ $guess -gt $target_number ]
  then
    echo "too big"
  fi
  if [ $guess = $target_number ]
  then
    echo "correct!!"
    exit 0
  fi
done
echo "your guesses are over!!!"