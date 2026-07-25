#!/bin/bash
aws s3api get-bucket-policy --bucket "$1" \
  --region ap-southeast-3 \
  --profile YOUR_AWS_PROFILE
