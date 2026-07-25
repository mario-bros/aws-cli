#!/bin/bash

# Variables
name=""
port=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <name> <port> --profile <aws_profile>"
  echo "  <name> The first positional argument (Mandatory)"
  echo "  <port> The second positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 3 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  name=$1
  port=$2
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


aws elbv2 create-target-group \
    --name "$name" \
    --protocol HTTP \
    --port $port \
    --target-type instance \
    --vpc-id vpc-074c59d808ba02df3 \
    --tags "Key"="Environment","Value"="Staging" "Key"="Project","Value"="portalsekolah" \
    --profile $aws_profile
