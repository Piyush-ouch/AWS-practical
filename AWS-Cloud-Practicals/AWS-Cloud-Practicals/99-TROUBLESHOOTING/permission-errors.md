# Permission troubleshooting

1. Check the active identity: `aws sts get-caller-identity`.
2. Confirm which profile is active: `aws configure list`.
3. Ask the account administrator for the minimum required permission.
4. Do not solve permission errors by attaching `AdministratorAccess` indiscriminately.
5. IAM changes can take a short time to propagate.
