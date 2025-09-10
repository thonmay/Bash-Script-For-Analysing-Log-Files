#!/bin/bash

LOG_DIR="${1:-/Users/thonmay/Documents/Scripting}"  # optional dir or default 
LOG_REPORT=${2:-/Users/thonmay/Documents/Scripting/Bash-Script-For-Analysing-Log-Files/log_report.txt}

echo -e "\nLog Files changed in the last 24 hours are:"
find $LOG_DIR -type f -name "*.log" -mtime -1

LOG_FILES=$(find $LOG_DIR -type f -name "*.log" -mtime -1)
ERROR_PATTERNS=("ERROR" "WARNING" "FATAL" "CRITICAL") 

echo -e "\n================================================================="
for file in $LOG_FILES; do
	echo -e "\n=============Scanning $file.....====================" > "$LOG_REPORT"
	for pattern in ${ERROR_PATTERNS[@]}; do
		error_count=$(grep -i -c $pattern $file)
		echo -e "\n[$error_count] $pattern FOUND:" >> $LOG_REPORT
		echo -e "=======================================================\n" >> $LOG_REPORT
		grep --color=always -i $pattern $file >> $LOG_REPORT
	done
	total_erros=$(grep -c -i -E "error|fatal|critical" $file)
	
	if [ $total_erros -gt 5 ]; then
		echo "! Action Required: Too many Erros in $file" 
	fi
	
	echo -e "=======================================================\n" >> $LOG_REPORT
done

echo -e "\n==================================================="	>> $LOG_REPORT
echo -e "\nScanning Completed" >> $LOG_REPORT

echo -e "\n=========Log Report is written in $LOG_REPORT==========="
