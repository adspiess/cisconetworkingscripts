#!/bin/bash

OUTPUT="/tmp/network-info.txt"

echo "===== HOSTNAME =====" > $OUTPUT
hostname >> $OUTPUT

echo "" >> $OUTPUT
echo "===== INTERFACES =====" >> $OUTPUT
ip addr >> $OUTPUT

echo "" >> $OUTPUT
echo "===== ROUTING TABLE =====" >> $OUTPUT
ip route >> $OUTPUT

echo "" >> $OUTPUT
echo "===== DNS SERVERS =====" >> $OUTPUT
cat /etc/resolv.conf >> $OUTPUT

echo "Network information saved to $OUTPUT"
