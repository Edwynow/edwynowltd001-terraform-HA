# 1. Create the IAM Role with an EC2 Trust Policy
resource "aws_iam_role" "ec2_s3_role" {
  name = "ec2-s3-full-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# 2. Attach the AWS-Managed S3 Full Access Policy to the Role
resource "aws_iam_role_policy_attachment" "s3_full_access" {
  role       = aws_iam_role.ec2_s3_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

# 3. Create an Instance Profile (Required to pass the role to EC2)
resource "aws_iam_instance_profile" "ec2_s3_profile" {
  name = "ec2-s3-full-access-profile"
  role = aws_iam_role.ec2_s3_role.name
}