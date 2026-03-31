# data "aws_region" "current" {}

# data "aws_organizations_organization" "example" {}

# data "aws_organizations_organizational_units" "example" {
#   parent_id = data.aws_organizations_organization.example.roots[0].id
# }

# # 1. Create the OU
# resource "aws_organizations_organizational_unit" "infrastructure" {
#   name      = "Infrastructure"
#   parent_id = data.aws_organizations_organization.example.roots[0].id
# }

# # 2. Attach the Control to the newly created OU
# resource "aws_controltower_control" "example" {
#   # Note: Ensure the region matches your Landing Zone home region
#   control_identifier = "arn:aws:controltower:${data.aws_region.current.region}::control/AWS-GR_EC2_VOLUME_INUSE_CHECK"

#   # Point directly to the resource above
#   target_identifier = aws_organizations_organizational_unit.infrastructure.arn

#   # This ensures the OU exists before the control tries to attach
#   depends_on = [aws_organizations_organizational_unit.infrastructure]
# }
