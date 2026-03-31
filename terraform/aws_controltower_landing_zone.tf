resource "aws_controltower_landing_zone" "main" {
  version = local.landing_zone_version

  manifest_json = jsonencode({
    governedRegions = local.governed_regions

    centralizedLogging = {
      accountId = "584560776567" # Account: CloudTrail administrator
      configurations = {
        loggingBucket       = { retentionDays = 365 }
        accessLoggingBucket = { retentionDays = 3650 }
      }
      enabled = true
    }

    securityRoles = {
      accountId = "408669857370" # Account: Aggregator account
      enabled   = true
    }

    config = {
      accountId = "408669857370" # Account: Aggregator account
      configurations = {
        loggingBucket       = { retentionDays = 365 }
        accessLoggingBucket = { retentionDays = 3650 }
      }
      enabled = true
    }

    backup = {
      enabled = true
      configurations = {
        centralBackup = {
          accountId = local.central_backup_id
        }
        backupAdmin = {
          accountId = local.backup_adminstrator_id
        }
        kmsKeyArn = aws_kms_key.main.arn
      }
    }

    # IAM Identity Center
    accessManagement = {
      enabled = true
    }
  })

  depends_on = [
    aws_kms_key_policy.main,
    aws_kms_replica_key.replicas
  ]

  timeouts {
    create = "120m"
    update = "120m"
    delete = "120m"
  }
}
