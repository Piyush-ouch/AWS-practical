# Practical 3 — Application Load Balancer using AWS CLI

## Architecture prerequisites
- A VPC with at least two subnets in different Availability Zones.
- Two public subnets for an internet-facing ALB.
- An ALB security group allowing inbound HTTP (80) from your test client.
- Target EC2 instances running a web server on the target port (example 80).
- Target instance security group must allow inbound traffic on the target port from the ALB security group.
- Use a unique name (ALB and target group names have AWS naming constraints).

## Run order
1. Create ALB security group and allow HTTP from client.
2. Create target group.
3. Register running EC2 instances.
4. Create ALB in two subnets.
5. Create listener forwarding to target group.
6. Check target health and test DNS name.

Use the VPC/subnet and security group IDs from the VPC practical. For a real deployment, terminate resources and delete ALB/listener/target group/security groups after testing.
