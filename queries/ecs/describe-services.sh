#!/bin/bash
aws ecs describe-services \
  --cluster "$1" \
  --services "$2" \
  --profile YOUR_AWS_PROFILE
