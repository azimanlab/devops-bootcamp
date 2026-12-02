module "my_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.9"

  name = "rackula-vpc"
  cidr = "10.30.0.0/16"
  azs  = ["ap-southeast-1a"]

  public_subnets  = ["10.30.1.0/24"]
  private_subnets = ["10.30.2.0/24"]

  map_public_ip_on_launch = true
  enable_nat_gateway      = true
  single_nat_gateway      = true

  nat_gateway_tags = { Name = "rackula-nat" }
}
