#!/bin/bash
aws autoscaling describe-launch-configurations \
  --launch-configuration-names "$1" \
  --no-paginate \
  --profile YOUR_AWS_PROFILE
