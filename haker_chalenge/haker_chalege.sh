#!/usr/bin/bash

echo "==========================================================="
echo
echo "                     SYSTEM REPORT                         "
echo
echo "==========================================================="
echo
echo
echo "computer name"
echo     $HOSTNAME
echo
echo
echo "current user"
echo     $USER
echo
echo
echo "current date"
date=`date`
echo     $date
echo
echo
echo "kernel"
kernel=`uname`
echo     $kernel
echo
echo
echo "ip address"
ip_address=`hostname -I`
echo     $ip_address
echo
echo
echo "disk usage"
disk_usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo     $disk_usage
echo
echo
echo "memory usage"
memory_usage=$(free -h | awk 'NR==2 {print $3}' | tr =d '%')
echo     $memory_usage
echo
echo
echo "logged_in users"
logged_in_users=`whoami`
echo     $logged_in_users
echo
echo
echo "Top 5 largest files in home"
largest_files=`find ~ -type f -exec du -h {} + | sort -rh | head -5`
echo     $largest_files
echo
echo
echo "Top 5 running processes by memory"
largest_running_processes=`ps aux --sort=-%mem | head -6`
echo     $largest_running_processes
echo
echo "==========================================================="