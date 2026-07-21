#!/bin/bash
set -e
mkdir logs archive
cd logs
for i in {1..3}
do
  echo "sample text">>touch$i.logs
done

tar -czvf archive/logs_backup.tar.gz logs


