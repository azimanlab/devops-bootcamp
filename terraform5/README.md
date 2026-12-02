# Terraform 5 - Rackula on AWS

Provisions one VPC with one public subnet and one private subnet, a NAT gateway,
one security group, and three `t3.micro` Ubuntu 24.04 instances running Rackula
with Docker Compose.

## Rackula ports

| Port | Exposure | Purpose |
| ---- | -------- | ------- |
| 8080 | Public (security group) | Rackula web UI / nginx |
| 3001 | Docker network only | Rackula persistence API |

Both public instances use the same user-data and the
`deploy/docker-compose.persist.yml` stack, so layouts persist in
`/opt/rackula/data` on each instance.

The private instance uses the same stack and reaches Docker Hub / GHCR through
the NAT gateway. It has no public IP and no direct inbound route from the
internet.

## SSM access

The instance profile attaches the AWS managed policy
`AmazonSSMManagedInstanceCore`. No SSH key or port 22 ingress is required.

## Usage

```bash
terraform init
terraform plan
terraform apply

terraform output -raw rackula_url
terraform output -raw ssm_command

terraform output -raw rackula_url_2
terraform output -raw ssm_command_2

terraform output -raw rackula_url_private
terraform output -raw ssm_command_private
terraform output -raw ssm_port_forward_private
```

Open each public URL after cloud-init finishes. Use the matching `ssm_command`
output to connect to each instance.

## Private instance access

The private instance has no public IP. To open its Rackula UI locally, run the
`ssm_port_forward_private` command, then browse to `http://localhost:8080`.
