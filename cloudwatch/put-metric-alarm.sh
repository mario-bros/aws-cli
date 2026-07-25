#!/bin/bash

# Variables
alarm_metric_file=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <alarm_metric_file> --profile <aws_profile>"
  echo "  <alarm_metric_file> The first positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ -z "$1" ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  alarm_metric_file=$1
  shift # Remove the first positional argument from $@
fi

# Parse remaining options using getopts
echo "$1";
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


aws cloudwatch put-metric-alarm \
    --cli-input-yaml file://"$alarm_metric_file" \
    --profile "$aws_profile"
