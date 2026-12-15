# AWS CLI setup

Run these from CMD:
```cmd
aws --version
aws configure
aws sts get-caller-identity
aws configure list
aws ec2 describe-regions --output table
```

Use `aws configure list-profiles` to see configured profiles. To use a named profile:
```cmd
aws sts get-caller-identity --profile <PROFILE_NAME>
aws ec2 describe-vpcs --profile <PROFILE_NAME> --region ap-south-1
```

Never store credentials in this repository.
