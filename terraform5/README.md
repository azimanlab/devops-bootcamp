# Terraform 5 - Rackula on AWS

Provisions one VPC, one public subnet, one security group, and two `t3.micro`
Ubuntu 24.04 instances running Rackula with Docker Compose.

## Rackula ports

| Port | Exposure | Purpose |
| ---- | -------- | ------- |
| 8080 | Public (security group) | Rackula web UI / nginx |
| 3001 | Docker network only | Rackula persistence API |

Both instances use the same user-data and the
`deploy/docker-compose.persist.yml` stack, so layouts persist in
`/opt/rackula/data` on each instance.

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
```

Open each URL after cloud-init finishes. Use the matching `ssm_command` output
to connect to each instance.
