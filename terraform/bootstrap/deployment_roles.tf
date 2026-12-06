resource "aws_iam_policy" "staging_deployment" {
  name        = "AttendanceAppStagingDeploymentPolicy"
  description = "AWS deployment permissions for the staging GitHub Actions environment"
  policy      = file("../../github-actions-permissions.json")
}

resource "aws_iam_policy" "prod_deployment" {
  name        = "AttendanceAppProdDeploymentPolicy"
  description = "AWS deployment permissions for the production GitHub Actions environment"
  policy      = file("../../github-actions-permissions.json")
}

resource "aws_iam_role_policy_attachment" "staging_deployment" {
  role       = aws_iam_role.staging.name
  policy_arn = aws_iam_policy.staging_deployment.arn
}

resource "aws_iam_role_policy_attachment" "prod_deployment" {
  role       = aws_iam_role.prod.name
  policy_arn = aws_iam_policy.prod_deployment.arn
}
