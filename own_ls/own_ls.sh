#!/usr/bin/bash

printf "%-30s %s\n" "Name" "Size"
printf -- "-------------------------------------\n"

for file in *
do
  if [ -f "$file" ]
  then
    size_bytes=$(stat -c%s "$file")
    size_human=$(numfmt --to=iec --suffix=B "$size_bytes")
    printf "%-30s %s\n" "$file" "$size_bytes"
  fi
done

