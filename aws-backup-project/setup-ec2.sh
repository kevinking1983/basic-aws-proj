#!/bin/bash

# Update system
sudo yum update -y

# Install AWS CLI
sudo yum install -y awscli

# Install monitoring tools
sudo yum install -y htop tree

echo "Setup complete. Configure AWS credentials using:"
echo "aws configure"
