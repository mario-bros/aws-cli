#!/bin/bash

# Variables
repository_name=""
aws_profile=""

# Usage function
usage() {
  echo "Usage: $0 <repository_name> --profile <aws_profile>"
  echo "  <repository_name> The first positional argument (Mandatory)"
  echo "  --profile The profile name (Mandatory)"
  exit 1
}


# Ensure the first argument (value) exists
if [[ $# -lt 3 ]]; then
  echo "Error: Missing value parameter!"
  usage
else
  repository_name=$1
  shift # Remove the first positional argument from $@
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


echo "Repo Name: $1"
aws ecr create-repository \
    --repository-name "$repository_name" \
    --profile "$aws_profile"