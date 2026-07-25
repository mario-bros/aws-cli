#!/bin/bash
aws ecr get-repository-policy \
  --repository-name "$1" \
  --profile YOUR_AWS_PROFILE

