#!/bin/bash
set -e
touch service_status.txt
echo "Script for checking the services on $HOSTNAME and $(date)" > service_status.txt


Status=$(systemctl is-active docker)
status_sshd=$(systemctl is-active sshd)

if [ "$Status" == "active" ]; then
    if [ "$status_sshd" == "active" ]; then
        echo "Both Docker and SSHD services are running" >> service_status.txt
    else
        echo "Docker service is running but SSHD service is not running" >> service_status.txt
    fi
elif [ "$status_sshd" == "active" ]; then
    echo "SSHD service is running but Docker service is not running" >> service_status.txt
else
    echo "Both Docker and SSHD services are not running"  >> service_status.txt           

fi 