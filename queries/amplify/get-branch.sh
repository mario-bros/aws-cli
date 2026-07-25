#!/bin/bash

# Variables
app_id=""
branch_name=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <app_id> <branch_name> --profile <aws_profile>"
  echo "  <app_id> The first positional argument (Mandatory)"
  echo "  <branch_name> The second positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}

# Ensure the first argument (value) exists
if [[ -z "$1" ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  app_id=$1
  branch_name=$2
  shift 2 # Remove the first positional argument from $@
fi

# Parse remaining options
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


aws amplify get-branch \
  --app-id "$app_id" \
  --branch-name "$branch_name" \
  --profile "$aws_profile"
