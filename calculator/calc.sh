#!/usr/bin/bash

while true
do
  echo "Menu
  1) add
  2) subtract
  3) multiply
  4) divide
  5) exit
  "
  read -p "enter your choose in Menu: " choose
  if [ $choose = "1" ]
  then
    read -p "enter your firest number: " firest_number
    read -p "enter your second number: " second_nubmer
    result=$((firest_number + second_nubmer))
    echo "$result"
    echo
    echo
  fi
  if [ $choose = "2" ]
  then
    read -p "enter firest number: " firest_number
    read -p "enter second number: " second_nubmer
    result=$(( firest_number - second_nubmer))
    echo "$result"
    echo
    echo
  fi
  if [ $choose = "3" ]
  then
    read -p "enter firest number: " firest_number
    read -p "enter second number: " second_nubmer
    result=$(( firest_number * second_nubmer))
    echo "$result"
    echo
    echo
  fi
  if [ $choose = "4" ]
  then
    read -p "enter firest number: " firest_number
    read -p "enter second number: " second_nubmer
    result=$(( firest_number / second_nubmer))
  echo "$result"
  echo
  echo
  fi
  if [ $choose = "5" ]
  then
  echo "by !!!!"
  exit 0
  fi
done