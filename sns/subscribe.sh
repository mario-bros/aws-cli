#!/bin/bash

# Variables
topic_arn=""
email_endpoint=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <topic_arn> <email_endpoint> --profile <aws_profile>"
  echo "  <topic_arn> The first positional argument (Mandatory)"
  echo "  <email_endpoint> The second positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}

# Ensure three positional arguments exists
if [[ $# -lt 2 ]]; then
  echo "Error: Missing value parameters! Expected 2, got $#."
  usage
  exit 1
fi

# Ensure the first arguments (value) exists
if [[ -z "$1" || -z "$2" ]]; then
  echo "Error: Missing value parameters!"
  usage
else
  topic_arn=$1
  email_endpoint=$2
  shift 2 # Remove the first until third positional argument from $@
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


aws sns subscribe \
    --topic-arn "$topic_arn" \
    --protocol email \
    --notification-endpoint "$email_endpoint" \
    --region ap-southeast-3 \
    --profile "$aws_profile"
