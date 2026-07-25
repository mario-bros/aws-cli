#!/bin/bash
aws rds describe-db-instances \
  --db-instance-identifier "$1" \
  --profile YOUR_AWS_PROFILE

