#!/bin/bash

devices=(
  "192.168.1.1"
  "192.168.1.10"
  "192.168.1.20"
)

for device in "${devices[@]}"
do
    if ping -c 2 $device > /dev/null
    then
        echo "$device is ONLINE"
    else
        echo "$device is OFFLINE"
    fi
done
