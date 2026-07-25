#!/bin/bash

# Variables
log_group_name=""
retention_policy_in_days=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <log_group_name> --profile <aws_profile>"
  echo "  <log_group_name> The first positional argument (Mandatory)"
  echo "  <retention_policy_in_days> The second positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 3 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  log_group_name=$1
  retention_policy_in_days=$2
  shift 2 # Remove the first positional argument from $@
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


aws logs put-retention-policy \
    --log-group-name $log_group_name \
    --retention-in-days $retention_policy_in_days \
    --profile $aws_profile
