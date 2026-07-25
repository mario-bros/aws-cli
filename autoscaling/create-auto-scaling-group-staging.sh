#!/bin/bash

# Variables
name=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <name> --profile <aws_profile>"
  echo "  <name> The first positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 3 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  name=$1
  name=$2
  shift # Remove the first positional argument from $@
fi

# Parse remaining options using getopts
# echo "$1";
while [[ "$#" -gt 0 ]]; do
  case "$1" in
    --profile)
      if [[ -z "$2" || "$2" =~ ^- ]]; then
        echo "Error: Missing or invalid value for --profile. Please provide a valid profile."
        usage
      fi

      if [[ -n "$1" && ! "$2" =~ ^- ]]; then
        aws_profile=$2
        shift 2
      else
        echo "Error: --profile requires a value!"
        usage
      fi
      ;;
    *)
      echo "Error: Invalid argument: $1"
      usage
      ;;
  esac
done


aws autoscaling create-auto-scaling-group \
    --auto-scaling-group-name "$1" \
    --target-group-arns arn:aws:elasticloadbalancing:ap-southeast-3:816108997190:targetgroup/fe-ECS-portalsekolah-SPMB-TG/96812babafc0cbb3 \
    --launch-template LaunchTemplateId=lt-08f2d0a6050126767 \
    --min-size 1 \
    --max-size 1 \
    --desired-capacity 1 \
    --vpc-zone-identifier "subnet-0931a937b9930055c,subnet-0e999644bddd37393,subnet-0aad8e09a8af94673" \
    --profile YOUR_AWS_PROFILE

    # --target-group-arns "$2" \
    
