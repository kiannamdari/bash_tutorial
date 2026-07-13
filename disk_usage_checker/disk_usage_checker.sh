#!/usr/bin/bash

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$usage" -gt 79 ]
then
  echo "WARNING"
  echo "disk usage is $usage%"
else
  echo "disk usage is normal and equal to $usage%"
fi
