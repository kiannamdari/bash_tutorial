#!/usr/bin/bash

logs=("ERROR" "INFO" "INFO" "WARNING" "ERROR" "ERROR" "INFO")

info_counter=0
error_counter=0
warning_counter=0

for item in "${logs[@]}"
do
  if [ "$item" = "ERROR" ];
  then
    let error_counter+=1
  fi
  if [ "$item" = "INFO" ];
  then
    let info_counter+=1
  fi
  if [ "$item" = "WARNING" ];
  then
    let warning_counter+=1
  fi
done
echo "WARNING = $warning_counter"
echo "INFO = $info_counter"
echo "ERROR = $error_counter"