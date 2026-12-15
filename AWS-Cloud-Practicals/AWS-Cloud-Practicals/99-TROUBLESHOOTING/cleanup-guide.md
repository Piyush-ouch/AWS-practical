# Cleanup guide

Before deleting anything:
- Verify account and region using `aws sts get-caller-identity` and `aws configure list`.
- Check resource IDs and tags.
- Terminate EC2 instances only when they are lab instances.
- For ALB: delete listener/ALB, wait for deletion, then delete target group; remove security groups after ENIs are gone.
- For ASG: delete group (which may terminate instances), then launch template.
- For VPC: remove instances/ENIs, security groups, route table associations, custom route tables, IGW attachment/IGW, subnets, then VPC.
- For S3: empty bucket including versions and delete markers before deleting bucket.
- For IAM: remove access keys, login profiles, group memberships and attached policies before deleting users/groups/roles.
