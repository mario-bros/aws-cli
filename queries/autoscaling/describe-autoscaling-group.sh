#!/bin/bash
aws autoscaling describe-auto-scaling-groups \
  --auto-scaling-group-names "$1" \
  --profile YOUR_AWS_PROFILE