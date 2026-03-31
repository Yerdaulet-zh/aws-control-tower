resource "aws_organizations_organizational_unit" "infrastructure" {
  name      = "Infrastructure"
  parent_id = data.aws_organizations_organizational_units.parent.id
}

resource "aws_organizations_organizational_unit" "suspended" {
  name      = "Suspended"
  parent_id = data.aws_organizations_organizational_units.parent.id
}

resource "aws_organizations_organizational_unit" "workloads" {
  name      = "Workloads"
  parent_id = data.aws_organizations_organizational_units.parent.id
}

resource "aws_organizations_organizational_unit" "workloads_production" {
  name      = "Production"
  parent_id = aws_organizations_organizational_unit.workloads.id
}

resource "aws_organizations_organizational_unit" "workloads_non_production" {
  name      = "NonProduction"
  parent_id = aws_organizations_organizational_unit.workloads.id
}

resource "aws_organizations_organizational_unit" "platform" {
  name      = "Platform"
  parent_id = data.aws_organizations_organizational_units.parent.id
}

resource "aws_organizations_organizational_unit" "finance" {
  name      = "Finance"
  parent_id = data.aws_organizations_organizational_units.parent.id
}
