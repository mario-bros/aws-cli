# aws-cli

## ECR related use case
list all repositories:
```
./queries/ecr/list-repositories.sh 
```

create new ECR repo:
```
cd ecr/
./create-ecr.sh frontend-management-dev 
```

set repo policy :
```
cd ecr/
./set-repo-policy.sh "fe-portalsekolah-ppdb-dev"
```

check repo policy :
```
./queries/ecr/get-repo-policy.sh "frontend-main-dev" 
```

## Secret Manager use case
Step to create new secret manager :
```
cd secret-manager/
./create-secret.sh secret-name path/to/secret-value.json "Secret Description" --profile YOUR_AWS_PROFILE
```

Step to get new secret manager value:
```
./queries/get-secrets.sh secret-id --profile YOUR_AWS_PROFILE
```

Step to delete secret manager based on secret id (**`careful, because it will force deleted the secret id`**):
```
cd secret-manager/
./delete-secret.sh secret-id --profile YOUR_AWS_PROFILE
```

After you delete the secret id, you may want to create another same secret id, but then you will need to update the existing resource policy for this new secret id that will be used by some IAM groups. The steps below will allow some IAM groups to access the secret manager based on the policy file we provided:

Step to put resource policy on secret manager by using identity-based policy:
```
cd iam/
./create-policy-version.sh arn:aws:iam::YOUR_AWS_ACCOUNT_ID:policy/SecretsManagerNonProductionPolicy ./identity-based-policies/get-secret-value.json
```

Example structure for ./identity-based-policies/get-secret-value.json file is like below:
```
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": "secretsmanager:*",
            "Resource": "arn:aws:secretsmanager:ap-southeast-3:YOUR_AWS_ACCOUNT_ID:secret:*"
        }
    ]
}
```

This will added the version of existing policy of the intended group. Be aware that one policy is only has maximum of 5 versions to be existed, so if you want to revise with new version you may need to delete the older version like example below: 
```
cd iam/
./delete-policy-version.sh arn:aws:iam::YOUR_AWS_ACCOUNT_ID:policy/SecretsManagerNonProductionPolicy v3
```

On how to know which versions already existed, can check with the command below:
```
aws iam list-policy-versions --policy-arn arn:aws:iam::YOUR_AWS_ACCOUNT_ID:policy/SecretsManagerNonProductionPolicy --profile XXX
```

To verify content integrity,  use sort and hash script to produce SHA string each time there will be a change that tracked on some referential docs.
```
cd secret-manager/applications/
./sort_and_hash_env.py FE-ReactJS/<environment-secret-file-to-be-sorted-and-hash>.json
``` 


## Auto scaling group use case
```
cd autoscaling/
./update-auto-scaling-group.sh Main-Backend-API-Deployment-ASG 4 175
```

To query existing setting of auto scaling group, use this :
```
./queries/autoscaling/describe-autoscaling-group.sh Main-Backend-API-Deployment-ASG 
```

# ECS creation use case

create new ECR repo:
```
cd ecr/
./create-ecr.sh fe-portalsekolah-assessment-staging --profile YOUR_AWS_PROFILE 
```

set repo policy :
```
cd ecr/
./set-repo-policy.sh "fe-portalsekolah-assessment-staging" --profile YOUR_AWS_PROFILE 
```

check repo policy :
```
./queries/ecr/get-repo-policy.sh "fe-portalsekolah-assessment-staging" --profile YOUR_AWS_PROFILE 
```

Create Task-Definition family first:
```
cd ecs/
./register-task-definition.sh taskDefFamilies/fe-portalsekolah-assessment-stg.yaml --profile YOUR_AWS_PROFILE
```

Create new log group that follow 'awslogs-group' naming :
```
cd logs/
./create-log-group.sh fe-portalsekolah-assessment-staging-TaskDef --profile YOUR_AWS_PROFILE 

./put-retention-policy.sh fe-portalsekolah-assessment-staging-TaskDef 7 --profile YOUR_AWS_PROFILE 
```


Create Target group for staging:
```
cd elbv2/
./elbv2-create-target-group-staging.sh fe-ECS-portalsekolah-Assessment-TG 3000 --profile YOUR_AWS_PROFILE

then look at the result and get the TargetGroupArn:
"TargetGroupArn": "arn:aws:elasticloadbalancing:ap-southeast-3:YOUR_AWS_ACCOUNT_ID:targetgroup/fe-portalsekolah-ASSESSMENT-TG/409793ac60ddda27"

put this ARN number in the rule manifest file, then issue this cmd:

./elbv2-create-rule.sh rules/staging-assessment.yaml --profile YOUR_AWS_PROFILE
```

Create new entry in Route53 to associate created ALB's rule with A record alias according to the required FQDN. 

Create Launch template via GUI console or using existing one that being stated in the autoscaling/staging/frontend-assessment-stg-ASG.yaml such as 'lt-0b5099f39536c49ea'.


Create Auto Scaling Group :
```
cd autoscaling
./create-auto-scaling-group.sh staging/frontend-assessment-stg-ASG.yaml --profile YOUR_AWS_PROFILE 
```

Get the ASG arn then paste it into the manifest file for capacity provider.

Create Capacity provider item:
```
cd ecs
./create-capacity-provider.sh capacityProviders/Capacity-Frontend-PortalSekolah-Assessment-Staging.yaml --profile YOUR_AWS_PROFILE 
```

Query existing capacity providers:
```
aws ecs describe-capacity-providers --profile YOUR_AWS_PROFILE 
```

Put cluster with newly created Capacity provider item:
```
cd ecs
./put-cluster-capacity-provider.sh capacityProviders/clusterCapacityProviders-staging.yaml --profile YOUR_AWS_PROFILE 
```

Dont forget to monitor the instance that registered to the cluster as result of associating cluster with new capacity provider, ensure the state of the instance is not DRAINING but must be ACTIVE. If the status is DRAINING, then activate it through the gui console or AWS CLI by using :

```
aws ecs update-container-instances-state \
    --container-instances 768b28001cf046b68c4b1394f7d78194 \
    --status ACTIVE
```

Consult https://awscli.amazonaws.com/v2/documentation/api/latest/reference/ecs/update-container-instances-state.html#examples


Final step is to create the ECS service itself by issuing:
```
cd ecs
./create-service.sh services/FE-Assessment-staging.yaml --profile YOUR_AWS_PROFILE
```

Check ALB Target group health status, verify the port that being registered with the instance must be inline and same as the docker container port that running in the container instance.

## ECS service deletion
aws ecs delete-service --cluster portalsekolah-staging --service fe-portalsekolah-assessment-stg --force --profile YOUR_AWS_PROFILE


# Cloufront use case

## Cloufront distribution creation
Start from S3 General purpose bucket creation:
```
cd S3/s3api
./create-bucket.sh management-staging.portalsekolah --profile YOUR_AWS_PROFILE 

./put-bucket-cors.sh management-staging.portalsekolah buckets/management-staging-cors.json --profile YOUR_AWS_PROFILE 
```

Next step is to create Cloudfront distribution:
```
cd cloudfront
./create-origin-access-control.sh ./management/oac-staging.yaml --profile YOUR_AWS_PROFILE 
./create-distribution.sh ./management/staging.json --profile YOUR_AWS_PROFILE

```

Get the Cloudfront distribution arn number through the query:
```
cd cloudfront
./queries/cloudfront/get-distribution.sh EMGFQL8QHEOAE --profile YOUR_AWS_PROFILE 
```

Put the number into S3 policy that belongs to the cloudfront ID:
```
cd S3/s3api
./put-bucket-policy.sh management-staging.portalsekolah buckets/management-staging.json --profile YOUR_AWS_PROFILE 
```

## Cloufront distribution termination
Start from S3 General purpose bucket deletion:
```
cd S3/s3api
./delete-bucket-policy.sh management-staging.portalsekolah --profile YOUR_AWS_PROFILE 

./delete-bucket-cors.sh management-staging.portalsekolah --profile YOUR_AWS_PROFILE 

./delete-bucket.sh management-staging.portalsekolah --profile YOUR_AWS_PROFILE 
```

Then disable related distribution first:
```
cd cloudfront
./update-distribution.sh management/staging-update.yaml --profile YOUR_AWS_PROFILE

```

Get ETag revision number after disable the distribution:
```
cd cloudfront
./queries/cloudfront/get-distribution.sh EMGFQL8QHEOAE --profile YOUR_AWS_PROFILE 
```

Then delete related Cloudfront distribution:
```
cd cloudfront
./delete-distribution.sh EMGFQL8QHEOAE E3V4BY7GESR2XB --profile YOUR_AWS_PROFILE

```

Dont forget to delete the related OAC (Origin ACcess Control) , there is a prerequisite step to get the ETag revision number that can be used for deletion operation:
1. Get ETag number revision from OAC
```
cd cloudfront
./queries/cloudfront/get-origin-access-control.sh EE05IT0LXZIEE --profile YOUR_AWS_PROFILE
```

2. Delete operation of the associated OAC that belongs to the deleted distribution ID
```
cd cloudfront
./delete-origin-access-control.sh EE05IT0LXZIEE ETVPDKIKX0DER --profile YOUR_AWS_PROFILE 

```


## Amplify app creation
Start from new app creation:
```
cd amplify
./create-app.sh applications/library-management/dev.yaml --profile vpn.sg.mario-portalsekolah-stg  
```

Next step is to added or modify environment vars in each app:
```
cd amplify
/update-branch.sh applications/library-management/env-var.yaml --profile vpn.sg.mario-portalsekolah-stg            
```

To update platform mode per item can use this: 
```
cd amplify
/update-app.sh applications/next-assessment/update-app.yaml --profile vpn.sg.mario-portalsekolah-stg            
```

## Configuration for Your Environment

Before using these scripts, you'll need to:

1. Replace `YOUR_AWS_ACCOUNT_ID` with your actual AWS account ID
2. Replace `YOUR_AWS_PROFILE` with your AWS CLI profile name
3. Update any region references if you're not using `ap-southeast-3`
4. Create the necessary configuration files in each service directory

## Security Note

This repository contains sanitized versions of AWS CLI utility scripts. Make sure to:
- Never commit actual credentials or sensitive account information
- Use AWS CLI profiles for authentication
- Review all configuration files before applying to your environment
EOF

