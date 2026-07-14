#!/usr/bin/bash

read -p "Enter network prefix (e.g. 192.168.1): " prefix

for i in $(seq 1 254)
do
  ip="${prefix}.${i}"
  (
    if ping -c 1 -W 1 "$ip" &> /dev/null
    then
      echo "$ip is alive"
    fi
  ) &
done
