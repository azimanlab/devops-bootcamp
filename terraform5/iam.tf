resource "aws_iam_role" "rackula_ssm" {
  name = "rackula-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = { Name = "rackula-ssm-role" }
}

# Required for AWS Systems Manager Session Manager access (no SSH needed).
resource "aws_iam_role_policy_attachment" "rackula_ssm" {
  role       = aws_iam_role.rackula_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "rackula_ssm" {
  name = "rackula-ssm-profile"
  role = aws_iam_role.rackula_ssm.name
}
