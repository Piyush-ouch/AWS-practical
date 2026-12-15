# Common AWS CLI errors

- **Unable to locate credentials:** configure an approved profile or sign in through IAM Identity Center.
- **AccessDenied / UnauthorizedOperation:** active identity lacks the required IAM permission, or an SCP/permission boundary/session policy blocks it.
- **InvalidGroup.NotFound:** wrong security group ID or region.
- **InvalidVpcID.NotFound:** wrong VPC ID or region.
- **InvalidSubnet:** subnet does not belong to the specified VPC, wrong AZ, or invalid CIDR.
- **BucketAlreadyExists:** S3 bucket names are globally unique; choose another name.
- **BucketNotEmpty:** delete all objects and all versions/delete markers before deleting a versioned bucket.
- **Target.NotRegistered / unhealthy target:** check registration, app process, health-check path/port, target SG and ALB SG.
- **InsufficientInstanceCapacity:** selected instance type/AZ temporarily lacks capacity; choose another supported AZ/type.
