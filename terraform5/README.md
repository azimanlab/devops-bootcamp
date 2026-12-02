# Terraform 5 - Rackula on AWS

Provisions one VPC, one public subnet, one security group, and one `t3.micro`
Ubuntu 24.04 instance running Rackula with Docker Compose.

## Rackula ports

| Port | Exposure | Purpose |
| ---- | -------- | ------- |
| 8080 | Public (security group) | Rackula web UI / nginx |
| 3001 | Docker network only | Rackula persistence API |

The `deploy/docker-compose.persist.yml` stack is used so layouts persist in
`/opt/rackula/data` on the instance.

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
```

Open the `rackula_url` after cloud-init finishes. Use the `ssm_command` output
to connect to the instance.
