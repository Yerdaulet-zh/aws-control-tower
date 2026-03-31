data "aws_region" "current" {}

data "aws_caller_identity" "current" {}

data "aws_organizations_organization" "current" {}

data "aws_organizations_organizational_units" "parent" {
  parent_id = data.aws_organizations_organization.current.roots[0].id
}

data "aws_organizations_organizational_unit" "sandbox" {
  parent_id = data.aws_organizations_organizational_units.parent.id
  name      = "Sandbox"
}

data "aws_organizations_organizational_unit" "security" {
  parent_id = data.aws_organizations_organizational_units.parent.id
  name      = "Security"
}

data "aws_organizations_organizational_unit_child_accounts" "security_accounts" {
  parent_id = data.aws_organizations_organizational_unit.security.id
}

