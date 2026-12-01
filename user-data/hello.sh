#!/bin/bash
# user data: runs once, as root, at the instance's first boot
apt-get update -y
echo "Built by user data on $(date) for the SITE lab" > /home/ubuntu/hello.txt
chown ubuntu:ubuntu /home/ubuntu/hello.txt
