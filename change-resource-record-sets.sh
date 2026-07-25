#!/bin/bash
echo "Repo Name: $1"
aws ecr create-repository \
    --repository-name "$1" \
    --profile YOUR_AWS_PROFILE