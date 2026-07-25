#!/bin/bash
aws autoscaling update-auto-scaling-group \
    --auto-scaling-group-name "$1" \
    --min-size "$2" \
    --max-size "$3" \
    --health-check-grace-period 120 \
    --profile YOUR_AWS_PROFILE
