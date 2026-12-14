#!/bin/bash
# Test if disk usage can be retrieved as a number.

usage=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')
echo "Disk usage: $usage%"
