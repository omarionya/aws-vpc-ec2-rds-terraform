#!/bin/bash
# SSH into private EC2 via public EC2 as bastion host
# Requires terraform output `public_ip` and `private_ip`

PUBLIC_IP=$(terraform output -raw public_ip)
PRIVATE_IP=$(terraform output -raw private_ip)
KEY_FILE="yourkey.pem" # replace with your key

echo "Connecting to private EC2 at $PRIVATE_IP via bastion $PUBLIC_IP..."
ssh -i $KEY_FILE -A ec2-user@$PUBLIC_IP ssh -i $KEY_FILE ec2-user@$PRIVATE_IP

