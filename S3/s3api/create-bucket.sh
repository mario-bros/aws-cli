#!/bin/bash

# Variables
s3_config_file=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <s3_config_file> --profile <aws_profile>"
  echo "  <s3_config_file> The first positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 2 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  s3_config_file=$1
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

aws s3api create-bucket \
    --cli-input-yaml file://"$s3_config_file" \
    --profile "$aws_profile"
