#!/bin/bash
aws ec2 describe-instances \
  --filters "Name=vpc-id,Values=vpc-0fb844d31e7e6ac87" "Name=instance-state-name,Values=running" \
  --query "Reservations[*].Instances[*].[InstanceId,InstanceType,PrivateIpAddress,PublicIpAddress]" \
  --output json \
  --profile YOUR_AWS_PROFILE