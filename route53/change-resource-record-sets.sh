#!/bin/bash
aws route53 change-resource-record-sets \
    --hosted-zone-id $1 \
    --change-batch file://$2 \
    --profile YOUR_AWS_PROFILE