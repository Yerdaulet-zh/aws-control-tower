resource "aws_controltower_baseline" "sandbox" {
  baseline_identifier = "arn:aws:controltower:eu-central-1::baseline/17BSJV3IGJ2QSGA2"
  baseline_version    = "5.0"
  target_identifier   = data.aws_organizations_organizational_unit.sandbox.arn

  # 1. Identity Center (Required)
  parameters {
    key   = "IdentityCenterEnabledBaselineArn"
    value = "arn:aws:controltower:eu-central-1:809683733742:enabledbaseline/XANOB15SRJI6PIDSS"
  }

  tags = {
    "ReSync" = "True"
  }
}

# AWS Backup Baseline
resource "aws_controltower_baseline" "sandbox_backup" {
  baseline_identifier = "arn:aws:controltower:eu-central-1::baseline/APO9ATVPBKFRRGLK"
  baseline_version    = "1.0"
  target_identifier   = data.aws_organizations_organizational_unit.sandbox.arn
}

resource "aws_controltower_baseline" "default_baseline" {
  for_each          = local.default_baseline_OUs
  target_identifier = each.value

  baseline_identifier = "arn:aws:controltower:eu-central-1::baseline/17BSJV3IGJ2QSGA2"
  baseline_version    = "5.0"

  parameters {
    key   = "IdentityCenterEnabledBaselineArn"
    value = "arn:aws:controltower:eu-central-1:809683733742:enabledbaseline/XANOB15SRJI6PIDSS"
  }
}
