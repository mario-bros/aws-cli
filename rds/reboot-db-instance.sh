#!/bin/bash
aws rds reboot-db-instance \
  --db-instance-identifier "$1" \
  --force-failover \
  --profile YOUR_AWS_PROFILE
