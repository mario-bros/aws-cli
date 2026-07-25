#!/bin/bash

# Variables
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 --profile <aws_profile>"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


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


aws cloudfront list-distributions \
  --profile "$aws_profile"
