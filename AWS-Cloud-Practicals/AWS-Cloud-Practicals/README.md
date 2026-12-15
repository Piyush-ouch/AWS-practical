# AWS Cloud Practicals — Windows CMD Command Library

A practical-wise AWS CLI command library for Windows CMD/PowerShell. It covers:
1. VPC components
2. IAM operations
3. Application Load Balancer (ALB)
4. S3 operations (Console + CLI)
5. EC2 Auto Scaling Groups

## Important before running commands

- Install AWS CLI v2 and Git for Windows.
- Configure credentials using `aws configure` or an AWS IAM Identity Center profile.
- Never commit AWS access keys, secret keys, session tokens, passwords, or real account-specific secrets.
- Use a dedicated lab account and least-privilege permissions.
- Replace every `<PLACEHOLDER>` before running a command.
- Resource creation can incur charges. Delete lab resources after use.
- Commands are written for Windows CMD. Most AWS CLI commands also work in PowerShell, but batch variable syntax differs.
- Many commands depend on IDs returned by earlier commands. Copy the returned IDs into the next command's variables.
- Do not use the destructive cleanup commands until you have verified the resource IDs and contents.

## Quick start

```cmd
git clone https://github.com/<YOUR-GITHUB-USERNAME>/AWS-Cloud-Practicals.git
cd AWS-Cloud-Practicals
aws --version
aws sts get-caller-identity
```

When the repository already exists on your computer:

```cmd
cd path\to\AWS-Cloud-Practicals
git pull origin main
```

Run an individual command file from CMD:

```cmd
cd 01-VPC-COMPONENTS
notepad 01-create-vpc.cmd
```

Review/edit its variables, then run:

```cmd
01-create-vpc.cmd
```

Or run a single AWS command by opening the `.cmd` file and copying the command line into CMD.

## Repository map

| Folder | Practical |
|---|---|
| `00-AWS-CLI-SETUP` | Install, configure and verify AWS CLI |
| `01-VPC-COMPONENTS` | VPC, subnets, IGW, routes, security groups |
| `02-IAM-OPERATIONS` | Users, groups, policies, roles and access keys |
| `03-APPLICATION-LOAD-BALANCER` | ALB, target groups, listeners and target health |
| `04-S3-OPERATIONS` | S3 Console guide and CLI operations |
| `05-AUTO-SCALING-GROUPS` | Launch templates, ASG and scaling policies |
| `99-TROUBLESHOOTING` | Common errors and cleanup reminders |

## Recommended practical sequence

1. Complete `00-AWS-CLI-SETUP`.
2. Create a VPC and public subnets in `01-VPC-COMPONENTS`.
3. Create or use an EC2 instance for the ALB target group in `03-APPLICATION-LOAD-BALANCER`.
4. Complete S3 operations independently.
5. Complete IAM operations using an administrator/lab role only where required.
6. Complete Auto Scaling after preparing a launch template and suitable subnets.

## CMD vs PowerShell

These `.cmd` files use Windows batch syntax (`set NAME=value`). Do not paste the `set` lines into PowerShell. For PowerShell, use `$env:NAME="value"` or execute the AWS CLI command lines directly after replacing placeholders.

## Contributions

Use a separate branch for changes, test commands in a lab account, then commit and push.
