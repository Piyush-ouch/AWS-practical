# Verify AWS CLI identity and configuration

```cmd
aws --version
aws sts get-caller-identity
aws configure list
aws configure get region
aws configure list-profiles
```

`get-caller-identity` shows the AWS account and identity associated with the active credentials.
