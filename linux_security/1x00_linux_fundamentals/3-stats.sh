#!/bin/bash
LC_ALL=C ls -l -- "$1" | awk 'NR > 1 {print $3}' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $1, $2}'
