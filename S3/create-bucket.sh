#!/bin/bash
aws s3 mb s3://"$1" \
  --region ap-southeast-3 \
  --debug \
  --profile YOUR_AWS_PROFILE