#!/bin/bash
aws elbv2 create-rule \
    --listener-arn "$1" \
    --priority "$2" \
    --conditions file://"$3" \
    --actions file://"$4" \
    --tags "Key"="Name","Value"="Backend ECS" \
    --profile YOUR_AWS_PROFILE

