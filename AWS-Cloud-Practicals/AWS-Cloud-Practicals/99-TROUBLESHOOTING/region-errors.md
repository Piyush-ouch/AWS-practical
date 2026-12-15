# Region troubleshooting

Check:
```cmd
aws configure get region
aws ec2 describe-regions --output table
```
Specify region explicitly for regional resources:
```cmd
aws ec2 describe-vpcs --region ap-south-1
```
IAM is global; most EC2, ELB, Auto Scaling, CloudWatch and S3 bucket operations are region-sensitive in different ways.
