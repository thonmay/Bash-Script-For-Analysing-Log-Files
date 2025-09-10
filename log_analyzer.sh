#!/bin/bash

LOG_DIR="${1:-/Users/thonmay/Documents/Scripting}"  # optional file or default 
echo -e "\nLog Files changed within the 24 hours are:"

find $LOG_DIR -type f -name "*.log" -mtime -1

for file in $(find $LOG_DIR -type f -name "*.log" -mtime -1); do
	echo -e "\nScanning $file"
	grep --color=always -i -E "error|warning|fatal|limit|violation" -C 1 "$file"
done 	
echo -e "\nScanning Completed Successfully"
