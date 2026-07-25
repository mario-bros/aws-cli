#!/bin/bash
aws elbv2 create-target-group \
    --name "$1" \
    --protocol HTTP \
    --port "$2" \
    --target-type instance \
    --vpc-id vpc-04727e6d033624e5e \
    --tags "Key"="Environment","Value"="Production" "Key"="Project","Value"="portalsekolah" \
    --profile YOUR_AWS_PROFILE
