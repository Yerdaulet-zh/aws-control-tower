# Create the Central Backup Account
resource "aws_organizations_account" "central_backup" {
  name  = "Central Backup"
  email = "shapagat.medeu+backupcentral2@gmail.com"

  parent_id = aws_organizations_organizational_unit.infrastructure.id
  role_name = "OrganizationAccountAccessRole"

  iam_user_access_to_billing = "ALLOW"

  close_on_deletion = false
  create_govcloud   = false

  lifecycle {
    ignore_changes = [role_name]
  }
}

# Create the Backup Admin Account
resource "aws_organizations_account" "backup_admin" {
  name  = "Backup Admin"
  email = "shapagat.medeu+backupadmin2@gmail.com"

  parent_id = aws_organizations_organizational_unit.infrastructure.id
  role_name = "OrganizationAccountAccessRole"

  iam_user_access_to_billing = "ALLOW"

  close_on_deletion = false
  create_govcloud   = false

  lifecycle {
    ignore_changes = [role_name]
  }
}
