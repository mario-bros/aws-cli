#!/bin/bash

# Variables
secret_id=""
secret_json_file_relative_path=""
description=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <secret_id> <secret_json_file_relative_path> <description> --profile <aws_profile>"
  echo "  <secret_id> The first positional argument (Mandatory)"
  echo "  <secret_json_file_relative_path> The second positional argument (Mandatory)"
  echo "  <description> The third positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}

# Ensure three positional arguments exists
if [[ $# -lt 3 ]]; then
  echo "Error: Missing value parameters! Expected 3, got $#."
  usage
  exit 1
fi

# Ensure the first arguments (value) exists
if [[ -z "$1" || -z "$2" || -z "$3" ]]; then
  echo "Error: Missing value parameters!"
  usage
else
  secret_id=$1
  secret_json_file_relative_path=$2
  description=$3
  shift 3 # Remove the first until third positional argument from $@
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

echo "$aws_profile";
echo "$secret_id";
echo "$secret_json_file_relative_path";
echo "$description";


aws secretsmanager create-secret \
    --name "$secret_id" \
    --secret-string file://"$secret_json_file_relative_path" \
    --description "$description" \
    --profile "$aws_profile"
