#!/usr/bin/bash

read -p " which package? " package

if [ "`apt list --installed`" == *"$package"* ]
then
  echo "this package had installed"
  exit 1
else
  read -p "download it ? " question
  if [ "$question" = "yes" ]
  then
    sudo apt install $package
  fi
fi

