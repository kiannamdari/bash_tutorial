#!/usr/bin/bash

  read -p "enter your bad process name: " processname

for i in `ps aux`;
do
  if [ ! "$i" == *"$processname"*];
  then
    echo "process not exist"
    exit 1
  fi
  read -p "killed it ? " killed
  if [ "$killed" = "yes" ]
  then
    pkill $processname
  else
    exit 0
  fi
done