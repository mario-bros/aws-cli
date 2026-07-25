#!/bin/bash
aws sts assume-role \
  --role-arn "arn:aws:iam::YOUR_AWS_ACCOUNT_ID:role/eks-cluster-eksRole-role-83405a5" \
  --role-session-name "SessionName" \
  --profile YOUR_AWS_PROFILE