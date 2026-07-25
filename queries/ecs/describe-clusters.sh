#!/bin/bash
aws ecs describe-clusters \
  --cluster "$1" \
  --profile YOUR_AWS_PROFILE
