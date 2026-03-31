locals {
  landing_zone_version = "4.0"
  governed_regions = [
    "mx-central-1",
    "us-west-1",
    "eu-central-1",
    "sa-east-1",
    "us-east-1",
    # "af-south-1",
    "ap-northeast-1",
    "ap-southeast-1"
  ]
  kms_replica_regions = setsubtract(local.governed_regions, ["eu-central-1"])

  default_baseline_OUs = {
    "suspended"          = aws_organizations_organizational_unit.suspended.arn
    "infrastructure"     = aws_organizations_organizational_unit.infrastructure.arn
    "workloads"          = aws_organizations_organizational_unit.workloads.arn
    "workloads_prod"     = aws_organizations_organizational_unit.workloads_production.arn
    "workloads_non_prod" = aws_organizations_organizational_unit.workloads_non_production.arn
    "platform"           = aws_organizations_organizational_unit.platform.arn
    "finance"            = aws_organizations_organizational_unit.finance.arn
  }

  central_backup_id = [
    for a in data.aws_organizations_organizational_unit_child_accounts.security_accounts.accounts : a.id
    if a.name == "Central backup"
  ][0]

  backup_adminstrator_id = [
    for a in data.aws_organizations_organizational_unit_child_accounts.security_accounts.accounts : a.id
    if a.name == "Backup administrator"
  ][0]
}
