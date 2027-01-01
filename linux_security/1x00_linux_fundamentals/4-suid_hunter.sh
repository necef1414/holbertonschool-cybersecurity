#!/bin/bash
find /"$1" -type f -user root -perm -4000 2>/dev/null
