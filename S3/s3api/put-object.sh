#!/bin/bash
aws s3api put-object \
    --bucket "$1" \
    --key "$2" \
    --debug \
    --profile YOUR_AWS_PROFILE
