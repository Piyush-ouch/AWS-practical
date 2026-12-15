# Practical 5 — EC2 Auto Scaling Groups using AWS CLI

## Prerequisites
- A VPC and at least two subnets in different Availability Zones (recommended).
- A security group allowing the app port (example HTTP 80) from the ALB SG, or from your test source for a simple standalone demo.
- An AMI ID valid in your selected region.
- An EC2 key pair only if you need SSH access; do not commit private key files.
- IAM permissions for EC2, Auto Scaling and optionally CloudWatch.

## Run order
1. Create a launch template.
2. Create an Auto Scaling Group.
3. Describe the group and instances.
4. Change desired/min/max capacity.
5. Create a target-tracking scaling policy.
6. Verify scaling activities.
7. Delete the group and launch template after the lab.

For production, use an ALB target group and configure the ASG to attach to that target group. This starter practical focuses on core ASG operations.
