resource "aws_organizations_policy" "deny_all" {
  name        = "DenyAllPolicy"
  description = "Full lockdown for suspended accounts"
  type        = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "FullLockdown"
        Effect   = "Deny"
        Action   = "*"
        Resource = "*"
      }
    ]
  })
}

# resource "aws_organizations_policy" "allow_vpc_ec2" {
#   name        = "OnlyVpcAndEc2"
#   description = "Blocks everything except VPC and EC2"
#   type        = "SERVICE_CONTROL_POLICY"

#   content = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Sid    = "AllowSpecificServices"
#         Effect = "Allow"
#         Action = [
#           "ec2:*",
#           "vpc:*",
#           "sts:*" # Note: You usually need STS to allow "AssumeRole" to work!
#         ]
#         Resource = "*"
#       }
#     ]
#   })
# }
