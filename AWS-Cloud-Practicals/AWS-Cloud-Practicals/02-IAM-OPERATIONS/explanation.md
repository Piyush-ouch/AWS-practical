# IAM concepts

- **User:** identity for a person or workload needing long-term IAM credentials (prefer federation/roles where possible).
- **Group:** collection of IAM users; permissions attached to a group are inherited by its users.
- **Policy:** JSON permissions document describing Effect, Action, Resource and optional Condition.
- **Role:** assumable identity with a trust policy and permission policies; often used by AWS services or federated users.
- **Trust policy:** controls who can assume a role.
- **Permissions policy:** controls what an assumed role can do.
- **Access key:** programmatic credential; secret is displayed only at creation and must be protected.
- **Least privilege:** grant only the actions and resources required.
