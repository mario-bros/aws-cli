# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Repository Overview

This is a collection of AWS CLI utility scripts organized by AWS service for managing infrastructure components. The repository provides shell script wrappers around AWS CLI commands to streamline common operations for the portalsekolah project infrastructure.

## Architecture and Organization

### Directory Structure
The repository is organized by AWS service type:

- `ecr/` - Elastic Container Registry operations (create repos, set policies)
- `ecs/` - Elastic Container Service (task definitions, services, capacity providers)
- `secret-manager/` - AWS Secrets Manager operations 
- `iam/` - IAM policy management
- `autoscaling/` - Auto Scaling Group configuration
- `cloudfront/` - CloudFront distribution management
- `S3/` - S3 bucket operations
- `elbv2/` - Application Load Balancer v2 operations
- `amplify/` - AWS Amplify app management
- `route53/` - DNS and domain management
- `queries/` - Read-only query scripts organized by service
- Configuration directories containing YAML/JSON manifest files for each service

### Script Patterns
All shell scripts follow a consistent pattern:
- Accept positional arguments for main parameters
- Use `--profile` flag for AWS profile specification
- Include usage functions with detailed help
- Perform input validation and error handling
- Use `file://` references for JSON/YAML configuration files

### Key Configuration Files
- `taskDefFamilies/` - ECS task definition YAML templates
- `capacityProviders/` - ECS capacity provider configurations  
- `services/` - ECS service definitions
- Various service-specific manifest directories containing environment-specific configurations

## Common Development Commands

### ECR (Container Registry) Operations
```bash
# List all repositories
./queries/ecr/list-repositories.sh 

# Create new ECR repository
cd ecr/
./create-ecr.sh frontend-management-dev --profile YOUR_AWS_PROFILE

# Set repository policy
cd ecr/
./set-repo-policy.sh "fe-portalsekolah-ppdb-dev" --profile PROFILE_NAME

# Check repository policy
./queries/ecr/get-repo-policy.sh "frontend-main-dev" --profile PROFILE_NAME
```

### Secret Manager Operations
```bash
# Create new secret
cd secret-manager/
./create-secret.sh secret-name path/to/secret-value.json "Secret Description" --profile PROFILE_NAME

# Retrieve secret value
./queries/get-secrets.sh secret-id --profile PROFILE_NAME

# Delete secret (force deletion)
cd secret-manager/
./delete-secret.sh secret-id --profile PROFILE_NAME

# Sort and hash environment files for integrity verification
cd secret-manager/applications/
./sort_and_hash_env.py FE-ReactJS/<environment-secret-file>.json
```

### ECS Service Deployment
```bash
# Register task definition
cd ecs/
./register-task-definition.sh taskDefFamilies/fe-portalsekolah-assessment-stg.yaml --profile PROFILE_NAME

# Create ECS service
cd ecs/
./create-service.sh services/FE-Assessment-staging.yaml --profile PROFILE_NAME

# Create capacity provider
cd ecs/
./create-capacity-provider.sh capacityProviders/Capacity-Frontend-PortalSekolah-Assessment-Staging.yaml --profile PROFILE_NAME

# Update container instance state
aws ecs update-container-instances-state \
    --container-instances CONTAINER_ID \
    --status ACTIVE --profile PROFILE_NAME
```

### Auto Scaling Group Management
```bash
# Update auto scaling group
cd autoscaling/
./update-auto-scaling-group.sh Main-Backend-API-Deployment-ASG 4 175 --profile PROFILE_NAME

# Query auto scaling group settings
./queries/autoscaling/describe-autoscaling-group.sh Main-Backend-API-Deployment-ASG --profile PROFILE_NAME
```

### CloudFront Distribution Management
```bash
# Create origin access control
cd cloudfront/
./create-origin-access-control.sh ./management/oac-staging.yaml --profile PROFILE_NAME

# Create distribution
cd cloudfront/
./create-distribution.sh ./management/staging.json --profile PROFILE_NAME

# Update distribution (disable before deletion)
cd cloudfront/
./update-distribution.sh management/staging-update.yaml --profile PROFILE_NAME
```

### IAM Policy Management
```bash
# Create new policy version
cd iam/
./create-policy-version.sh arn:aws:iam::ACCOUNT:policy/PolicyName ./identity-based-policies/policy.json --profile PROFILE_NAME

# Delete policy version
cd iam/
./delete-policy-version.sh arn:aws:iam::ACCOUNT:policy/PolicyName v3 --profile PROFILE_NAME

# List policy versions
aws iam list-policy-versions --policy-arn arn:aws:iam::ACCOUNT:policy/PolicyName --profile PROFILE_NAME
```

## Development Guidelines

### AWS Profile Usage
All scripts require `--profile` parameter for AWS credential management. Profiles follow naming convention like `YOUR_AWS_PROFILE or `YOUR_AWS_PROFILE

### Configuration File Patterns
- ECS task definitions use YAML format in `taskDefFamilies/`
- Service definitions use YAML format in `services/` 
- CloudFront configurations use JSON format
- S3 bucket policies and CORS configurations use JSON format
- All configurations reference AWS account `YOUR_AWS_ACCOUNT_ID` and region `ap-southeast-3`

### Multi-Environment Support
The repository supports multiple environments through separate configuration files and directory structures:
- `staging/` directories for staging environment configurations
- Environment-specific naming conventions in file names
- Profile-based environment separation

### Resource Naming Conventions
- ECR repositories: `fe-portalsekolah-{service}-{environment}`
- ECS services: `fe-portalsekolah-{service}-{environment}`
- Log groups: `{service}-{environment}-TaskDef`
- Target groups: `fe-ECS-portalsekolah-{Service}-TG`

### Query Scripts
The `queries/` directory contains read-only scripts for retrieving resource information. These are organized by AWS service and provide safe ways to inspect current infrastructure state.

### Security Considerations
- Secret Manager integrates with integrity verification using SHA hash validation
- Resource policies are managed through separate JSON files
- IAM policies have version limits (maximum 5 versions per policy)
- All operations require explicit AWS profile specification

## Architecture Notes

### ECS Deployment Flow
1. Create ECR repository with policy
2. Create CloudWatch log group with retention policy  
3. Create ALB target group and rules
4. Create launch template and auto scaling group
5. Register ECS task definition
6. Create capacity provider and associate with cluster
7. Deploy ECS service
8. Verify target group health and container registration

### CloudFront + S3 Flow  
1. Create S3 bucket with CORS configuration
2. Create CloudFront Origin Access Control (OAC)
3. Create CloudFront distribution
4. Update S3 bucket policy to allow CloudFront access
5. For deletion: reverse order with distribution disabling step

### Resource Dependencies
- ECS services depend on: task definitions, capacity providers, target groups, security groups
- CloudFront distributions depend on: S3 buckets, OAC configurations, SSL certificates
- Auto scaling groups depend on: launch templates, subnets, security groups
- Secret Manager integrates with: IAM policies, resource-based policies

This repository serves as an infrastructure-as-code toolkit using AWS CLI rather than declarative tools like Terraform or CloudFormation.
