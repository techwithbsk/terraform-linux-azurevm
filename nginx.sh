#!/bin/bash
set -e  # Exit immediately if any command fails

# Update package index non-interactively
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -y

# Install Nginx
sudo apt-get install -y nginx

# Start and enable Nginx so it runs on boot
sudo systemctl start nginx
sudo systemctl enable nginx
