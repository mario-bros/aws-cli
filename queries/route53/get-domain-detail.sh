#!/bin/bash
aws route53domains get-domain-detail \
  --region ap-southeast-3 \
  --domain-name "$1" \
  --profile YOUR_AWS_PROFILE
