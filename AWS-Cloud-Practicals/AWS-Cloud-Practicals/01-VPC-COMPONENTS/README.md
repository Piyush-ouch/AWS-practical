# Practical 1 — VPC Components using AWS CLI

## What you create
A VPC, two public subnets (recommended for an ALB), an Internet Gateway, route table, default internet route, subnet associations and a security group.

## Before you start
- Choose an unused CIDR range, e.g. `10.20.0.0/16`.
- Choose two Availability Zones in the selected region.
- Example region: `ap-south-1`.
- A public subnet needs a route to an Internet Gateway. For internet access from an EC2 instance, the instance also needs a public IPv4 address and security-group rules.
- Copy each created ID into the next file. The files are intentionally separate for practical-wise execution.

## Run order
1. `01-create-vpc.cmd`
2. `02-create-subnets.cmd` (run once per subnet, or edit values and run twice)
3. `03-create-internet-gateway.cmd`
4. `04-attach-internet-gateway.cmd`
5. `05-create-route-table.cmd`
6. `06-add-route.cmd`
7. `07-associate-route-table.cmd` (repeat for each public subnet)
8. `08-create-security-group.cmd`
9. `09-add-security-group-rules.cmd`
10. `10-verify-vpc.cmd`

Cleanup is deliberately not automatic. Delete dependent resources first.
