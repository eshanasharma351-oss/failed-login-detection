#!/bin/bash

LOG_FILE="/var/log/auth.log"
OUTPUT_FILE="failed_logins.txt"

echo "Failed login attempts:" > $OUTPUT_FILE
grep "Failed password" $LOG_FILE >> $OUTPUT_FILE

cat $OUTPUT_FILE
