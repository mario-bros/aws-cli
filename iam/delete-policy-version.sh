#!/bin/bash
aws iam delete-policy-version \
    --policy-arn "$1" \
    --version-id "$2" \
    --profile YOUR_AWS_PROFILE
