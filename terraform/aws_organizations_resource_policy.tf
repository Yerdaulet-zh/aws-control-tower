# See: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/organizations_resource_policy

# resource "aws_organizations_resource_policy" "example" {
#   content = <<EOF
# {
#   "Version": "2012-10-17",
#   "Statement": [
#     {
#       "Sid": "DelegatingNecessaryDescribeListActions",
#       "Effect": "Allow",
#       "Principal": {
#         "AWS": "arn:aws:iam::123456789012:root"
#       },
#       "Action": [
#         "organizations:DescribeOrganization",
#         "organizations:DescribeOrganizationalUnit",
#         "organizations:DescribeAccount",
#         "organizations:DescribePolicy",
#         "organizations:DescribeEffectivePolicy",
#         "organizations:ListRoots",
#         "organizations:ListOrganizationalUnitsForParent",
#         "organizations:ListParents",
#         "organizations:ListChildren",
#         "organizations:ListAccounts",
#         "organizations:ListAccountsForParent",
#         "organizations:ListPolicies",
#         "organizations:ListPoliciesForTarget",
#         "organizations:ListTargetsForPolicy",
#         "organizations:ListTagsForResource"
#       ],
#       "Resource": "*"
#     }
#   ]
# }
# EOF
# }
