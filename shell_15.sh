#!/bin/bash
set -e
set -o pipefail
mkdir backup_sammple

for (( i=1; i<=10; i++ ))
do 
    touch backup_sammple/backup$i.tar
done

total_file_count=$(ls backup_sammple | wc -l)
echo "Total number of files created: $total_file_count"
 tar -cvf backup.tar backup_sammple/

if [ -f backup.tar ]; then
    echo "Backup created successfully."
  #  echo "size of backup file on $(date): is $(du -h | grep '/backup.tar' | awk '{print $1}')"
   # echo "size of backup file on $(date): is $(du -h backup.tar | awk '{print $1}')"
    #echo "size of backup file on $(date): is $(du -h backup.tar)"
    echo "size of backup file on $(date): is $(du -h backup.tar | cut -f1)"


else
    echo "Backup creation failed."
fi