# VPC components — viva / practical notes

- **VPC:** logically isolated virtual network in AWS.
- **Subnet:** range of IP addresses inside a VPC; associated with one Availability Zone.
- **Internet Gateway:** enables communication between a VPC and the internet when routes and public addressing are configured.
- **Route table:** controls where subnet traffic is directed.
- **Security Group:** stateful virtual firewall attached to network interfaces/instances.
- **Public subnet:** has a route to an Internet Gateway. An instance also needs a public IPv4/EIP to be directly internet reachable.
- **Private subnet:** normally has no direct route to an Internet Gateway; outbound internet may use a NAT Gateway.
- **CIDR:** notation describing an IP range, e.g. `10.20.0.0/16`.
