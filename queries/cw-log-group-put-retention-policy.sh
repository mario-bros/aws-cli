#!/bin/bash
: '
aws logs put-retention-policy \
    --log-group-name /ecs/login-lms-backend-dev \
    --retention-in-days 7 \
    --profile YOUR_AWS_PROFILE \
    --debug
'

aws logs put-retention-policy \
    --log-group-name "$1" \
    --retention-in-days 7 \
    --profile YOUR_AWS_PROFILE
    