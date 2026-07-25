#!/bin/bash
: '
aws logs describe-log-groups \
  --query "logGroups[?storedBytes != \`null\`].[logGroupName, storedBytes]" \
  --output table \
  --profile YOUR_AWS_PROFILE
'

aws logs describe-log-groups \
  --query "logGroups[?storedBytes != \`null\`].[logGroupName]" \
  --output text \
  --profile YOUR_AWS_PROFILE | sort -k2 -nr