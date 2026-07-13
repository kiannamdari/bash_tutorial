#!/usr/bin/bash

cd /home/tavaneshkade/workspace/linux_training/find_empty_files/test/

for item in `ls`;
do
  checker=`cat $item`
  if [ -z "$checker" ]
  then
    echo "$item"
  fi
done
