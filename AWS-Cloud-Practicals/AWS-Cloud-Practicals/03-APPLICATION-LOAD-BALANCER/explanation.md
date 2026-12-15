# ALB concepts

- **Application Load Balancer:** Layer 7 load balancer for HTTP/HTTPS.
- **Listener:** checks incoming connections on a protocol and port.
- **Rule:** routes requests based on host/path/header conditions.
- **Target group:** logical group of targets receiving forwarded requests.
- **Health check:** periodically checks target availability.
- **ALB DNS name:** AWS-provided hostname used by clients.
- **Availability Zones:** an internet-facing ALB normally needs subnets in at least two AZs.
- **Security groups:** ALB SG accepts client traffic; target SG accepts application traffic from the ALB SG.
