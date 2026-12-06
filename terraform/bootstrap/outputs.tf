output "github_oidc_provider_arn" {
  description = "ARN of the GitHub Actions OIDC provider"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "staging_role_arn" {
  description = "ARN of the staging GitHub Actions IAM role"
  value       = aws_iam_role.staging.arn
}

output "prod_role_arn" {
  description = "ARN of the production GitHub Actions IAM role"
  value       = aws_iam_role.prod.arn
}
