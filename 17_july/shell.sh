#!/bin/bash

set -e
mkdir application_logs
cd application_logs
touch app1.log app2.log app3.log error1.log error2.log 
echo "Sample log entry for app1" > app1.log
echo "Sample log entry for app2" > app2.log
echo "Sample log entry for app3" > app3.log
echo "Error log entry for error1" > error1.log

echo "Total log files :" 
ls *.log | wc -l

find . -type f -name "*.log" -empty -delete
echo " reaming log files after deleting empty log files :"
ls *.log | wc -l

