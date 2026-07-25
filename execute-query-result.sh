#!/bin/bash 
for i in $(./queries/cw-log-group-by-storage-usage.sh); do ./queries/cw-log-group-put-retention-policy.sh "$i"; done;
