#!/bin/bash
# SSH into the public EC2 instance
# Requires terraform output `public_ip`

PUBLIC_IP=$(terraform output -raw public_ip)
KEY_FILE="yourkey.pem" # replace with your key

echo "Connecting to EC2 at $PUBLIC_IP..."
ssh -i $KEY_FILE ec2-user@$PUBLIC_IP

