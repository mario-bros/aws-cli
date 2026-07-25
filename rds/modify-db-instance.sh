#!/bin/bash
aws rds modify-db-instance \
  --db-instance-identifier "$1" \
  --multi-az \
  --apply-immediately \
  --profile YOUR_AWS_PROFILE

