# Auto Scaling concepts

- **Launch template:** reusable EC2 launch configuration (AMI, instance type, security groups, user data, etc.).
- **Auto Scaling Group (ASG):** maintains a desired number of EC2 instances across selected subnets/AZs.
- **Minimum capacity:** lowest number of instances the group should maintain.
- **Desired capacity:** target number of instances.
- **Maximum capacity:** upper limit for scaling out.
- **Scaling policy:** changes capacity based on metrics or schedules.
- **Target tracking:** adjusts capacity to keep a metric near a target, e.g. average CPU utilization 50%.
- **Health checks:** allow Auto Scaling to replace unhealthy instances.
- **Scaling activities:** history explaining launches, terminations and failures.
