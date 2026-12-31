#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <directory>" >&2
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist" >&2
    exit 1
fi

LC_ALL=C ls -l -- "$1" |
awk 'NR > 1 {print $3}' |
sort |
uniq -c |
sort -nr |
head -n 1 |
awk '{print $1, $2}'
