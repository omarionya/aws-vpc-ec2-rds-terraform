#!/bin/bash
# Test internet connectivity from EC2
echo "Testing connectivity to Google DNS..."
ping -c 4 8.8.8.8

echo "Testing HTTP connectivity..."
curl -I https://www.google.com

