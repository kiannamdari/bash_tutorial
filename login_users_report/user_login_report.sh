#!/usr/bin/bash

if [[ `cat /etc/passwd` == *"ali"* ]];
then
  echo "ali = EXIST"
else
  echo "ali = NOT FOUND"
fi

if [[ `cat /etc/passwd` == *"sara"* ]]; then
  echo "sara = EXIST"
else
  echo "sara = NOT FOUND"
fi

if [[ `cat /etc//passwd` == *"john"* ]]; then
  echo "john = EXIST"
else
  echo "john = NOT FOUND"
fi

if [[  `cat /etc/passwd` == *"marry"* ]]; then
  echo "marry = EXIST"
else
  echo "marry = NOT FOUND"
fi