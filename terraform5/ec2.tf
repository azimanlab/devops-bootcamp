data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

module "my_server" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.4"

  name          = "rackula-server"
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = module.my_vpc.public_subnets[0]

  create_security_group  = false
  vpc_security_group_ids = [module.my_sg.id]

  iam_instance_profile        = aws_iam_instance_profile.rackula_ssm.name
  user_data                   = file("${path.module}/userdata.sh")
  user_data_replace_on_change = true

  tags = { Name = "rackula-server" }
}

module "my_server_2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.4"

  name          = "rackula-server-2"
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = module.my_vpc.public_subnets[0]

  create_security_group  = false
  vpc_security_group_ids = [module.my_sg.id]

  iam_instance_profile        = aws_iam_instance_profile.rackula_ssm.name
  user_data                   = file("${path.module}/userdata.sh")
  user_data_replace_on_change = true

  tags = { Name = "rackula-server-2" }
}

module "my_server_private" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.4"

  name          = "rackula-server-private"
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = module.my_vpc.private_subnets[0]

  create_security_group  = false
  vpc_security_group_ids = [module.my_sg.id]

  iam_instance_profile        = aws_iam_instance_profile.rackula_ssm.name
  user_data                   = file("${path.module}/userdata.sh")
  user_data_replace_on_change = true

  tags = { Name = "rackula-server-private" }
}
