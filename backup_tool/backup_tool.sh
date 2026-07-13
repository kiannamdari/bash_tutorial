#!/usr/bin/bash


directory=$1
if [ -z "$directory" ]
then
  echo "usage: $0 your directory name"
  exit 1
fi

if [ ! -d $directory ]
then
  echo "error: $directory directory is not exist"
  exit 1
else
  echo "your directory is exist"
fi

response=`tar -czf "${directory}_$(date +%Y_%m_%d_%H_%M_%S).tar.gz" "$directory"`
echo "from your directory exist a backup"