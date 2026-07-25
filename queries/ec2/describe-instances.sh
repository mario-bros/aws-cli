#!/bin/bash
aws ec2 describe-instances --filter Name=ip-address,Values=108.137.143.128 \
  --profile YOUR_AWS_PROFILE


