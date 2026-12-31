#!/bin/bash
grep -Rln -- "password =" "$1" 2>/dev/null || true
