#!/bin/bash

# Variables
dynamodb_table=""
dynamodb_key=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <dynamodb_table> <dynamodb_key> --profile <aws_profile>"
  echo "  <dynamodb_table> The first positional argument (Mandatory)"
  echo "  <dynamodb_key> The second positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 2 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  dynamodb_table=$1
  dynamodb_key=$2
  shift 2 # Remove the first two positional arguments from $@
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

# Check if file exists
echo "AWS Profile: $aws_profile"

# aws dynamodb delete-item \
#     --table-name "$dynamodb_table" \
#     --key '{"LockID": {"S": "'"$dynamodb_key"'"}}' \
#     --update-expression "REMOVE DIGEST" \
#     --profile "$aws_profile"


aws dynamodb delete-item \
    --table-name "$dynamodb_table" \
    --key '{"LockID": {"S": "'"$dynamodb_key"'"}}' \
    --profile "$aws_profile"
