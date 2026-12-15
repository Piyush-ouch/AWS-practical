# Common AWS CLI commands

```cmd
aws help
aws <service> help
aws sts get-caller-identity
aws ec2 describe-regions --output table
aws s3 ls
aws iam list-users
aws ec2 describe-vpcs
```

Specify region on a command when needed:
```cmd
aws ec2 describe-vpcs --region ap-south-1
```
