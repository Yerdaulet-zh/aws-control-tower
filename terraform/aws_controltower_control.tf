resource "aws_controltower_control" "GR_EC2_VOLUME_INUSE_CHECK" {
  control_identifier = "arn:aws:controltower:${data.aws_region.current.region}::control/AWS-GR_EC2_VOLUME_INUSE_CHECK"
  target_identifier = [
    for x in data.aws_organizations_organizational_units.parent.children :
    x.arn if x.name == "Sandbox"
  ][0]
}
