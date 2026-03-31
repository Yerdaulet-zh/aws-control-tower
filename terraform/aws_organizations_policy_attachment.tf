resource "aws_organizations_policy_attachment" "suspend_lockdown" {
  policy_id = aws_organizations_policy.deny_all.id
  target_id = aws_organizations_organizational_unit.suspended.id
}
