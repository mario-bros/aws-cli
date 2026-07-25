#!/bin/bash

# Variables
secret_id=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <secret_id> --profile <aws_profile>"
  echo "  <secret_id> The first positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}

# Ensure three positional arguments exists
if [[ $# -lt 1 ]]; then
  echo "Error: Missing value parameters! Expected 1, got $#."
  usage
  exit 1
fi

# Ensure the first arguments (value) exists
if [[ -z "$1" ]]; then
  echo "Error: Missing value parameters!"
  usage
else
  secret_id=$1
  shift 1 # Remove the first until third positional argument from $@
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

aws secretsmanager delete-secret \
    --secret-id "$secret_id" \
    --force-delete-without-recovery \
    --profile "$aws_profile"