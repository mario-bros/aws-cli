#!/bin/bash
aws iam create-policy-version \
    --policy-arn "$1" \
    --policy-document file://"$2" \
    --set-as-default \
    --profile YOUR_AWS_PROFILE