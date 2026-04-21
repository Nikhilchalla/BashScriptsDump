#!/bin/bash

DIR_Path="/mnt/g/logs"

Error_Pattern=("ERROR" "FATAL" "CRITICAL")

echo "analysing logs"
echo "=============="

echo -e "\nList of log files updated yesterday"
Log_File=$(find $DIR_Path -name "*.log" -mtime -1)
echo "$Log_File"

for log_file in $Log_File; do

    echo -e "\n"
    echo "======================"
    echo "===============$log_file==============="
    echo "======================"
    
    for Pattern in ${Error_Pattern[@]}; do
        echo -e "\nsearching for $Pattern logs in $log_file file"
        grep "$Pattern" "$log_file"

        echo -e "\nNumber of ${Error_Pattern[0]} logs found in $log_file"
        grep -c "$Pattern" "$log_file"
    done
done
