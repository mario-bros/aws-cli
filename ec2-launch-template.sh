#!/bin/bash
aws ec2 create-launch-template \
    --launch-template-name fe-assessment-portalsekolah-stg-LT \
    --launch-template-data '{"ImageId":"ami-090e8518ade650a53","InstanceType":"t3.small", "SecurityGroupIds": ["sg-0f64c08103d2998f0"], "BlockDeviceMappings": [{"DeviceName": "/dev/xvda", "Ebs": {"VolumeType": "gp2", "DeleteOnTermination":true, "SnapshotId":"snap-00a2cf2f16b0bdc4b", "Encrypted":true, } }] }' \
    --profile YOUR_AWS_PROFILE
