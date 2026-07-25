#!/bin/bash

# Variables
dynamodb_table_config_file=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <dynamodb_table_config_file> --profile <aws_profile>"
  echo "  <dynamodb_table_config_file> The first positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 2 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  dynamodb_table_config_file=$1
  shift 1 # Remove the first positional argument from $@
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
if [[ ! -f "$dynamodb_table_config_file" ]]; then
  echo "Error: File '$dynamodb_table_config_file' does not exist!"
  exit 1
fi

echo "Creating DynamoDB table using config: $dynamodb_table_config_file"
echo "AWS Profile: $aws_profile"

aws dynamodb create-table \
    --cli-input-yaml file://"$dynamodb_table_config_file" \
    --profile "$aws_profile"
