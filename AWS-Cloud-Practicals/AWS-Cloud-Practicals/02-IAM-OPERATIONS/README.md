# Practical 2 — IAM operations using AWS CLI

IAM is a global AWS service; IAM commands generally do not require `--region`.

## Operations included
- Create, list, get and delete IAM users.
- Create and manage groups; add/remove users.
- Create customer-managed policies and attach/detach policies.
- Create roles using a trust policy; attach permissions policies.
- List roles and attached policies.
- Create/list/delete access keys (keep secrets out of GitHub).

## Important
Use a lab account. Avoid creating long-lived access keys where possible. Use roles or IAM Identity Center for real workloads. Never print, screenshot, commit, or share secret access key values. Do not create administrator policies for ordinary users.
