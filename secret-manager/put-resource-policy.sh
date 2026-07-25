#!/bin/bash
aws secretsmanager put-resource-policy \
    --secret-id "$1" \
    --resource-policy file://"$2" \
    --block-public-policy \
    --profile YOUR_AWS_PROFILE
