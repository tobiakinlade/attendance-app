resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = ["sts.amazonaws.com"]

  thumbprint_list = [
    "6938fd4d98bab03faadb97b34396831e3780aea1"
  ]
}

locals {
  github_oidc_arn = aws_iam_openid_connect_provider.github.arn

  staging_trust_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Federated = local.github_oidc_arn
      }
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = "repo:${var.github_repository}:environment:staging"
        }
      }
    }]
  })

  production_trust_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Federated = local.github_oidc_arn
      }
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = "repo:${var.github_repository}:environment:prod"
        }
      }
    }]
  })
}

resource "aws_iam_policy" "state_backend_staging" {
  name        = "attendance-app-staging-state"
  description = "Terraform state access for the staging environment"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:GetObjectVersion"
        ]
        Resource = "arn:aws:s3:::${var.state_bucket_name}/attendance-app/staging/*"
      },
      {
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = "arn:aws:s3:::${var.state_bucket_name}"
        Condition = {
          StringLike = {
            "s3:prefix" = "attendance-app/staging/*"
          }
        }
      },
      {
        Effect = "Allow"
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:DeleteItem",
          "dynamodb:DescribeTable"
        ]
        Resource = "arn:aws:dynamodb:${var.aws_region}:*:table/${var.state_lock_table_name}"
      }
    ]
  })
}

resource "aws_iam_policy" "state_backend_prod" {
  name        = "attendance-app-prod-state"
  description = "Terraform state access for the production environment"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:GetObjectVersion"
        ]
        Resource = "arn:aws:s3:::${var.state_bucket_name}/attendance-app/prod/*"
      },
      {
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = "arn:aws:s3:::${var.state_bucket_name}"
        Condition = {
          StringLike = {
            "s3:prefix" = "attendance-app/prod/*"
          }
        }
      },
      {
        Effect = "Allow"
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:DeleteItem",
          "dynamodb:DescribeTable"
        ]
        Resource = "arn:aws:dynamodb:${var.aws_region}:*:table/${var.state_lock_table_name}"
      }
    ]
  })
}

resource "aws_iam_role" "staging" {
  name               = "AttendanceAppStagingTerraformRole"
  assume_role_policy = local.staging_trust_policy

  description = "Terraform and ECS deployment role for GitHub staging environment"
}

resource "aws_iam_role" "prod" {
  name               = "AttendanceAppProdTerraformRole"
  assume_role_policy = local.production_trust_policy

  description = "Terraform and ECS deployment role for GitHub production environment"
}

resource "aws_iam_role_policy_attachment" "staging_state" {
  role       = aws_iam_role.staging.name
  policy_arn = aws_iam_policy.state_backend_staging.arn
}

resource "aws_iam_role_policy_attachment" "prod_state" {
  role       = aws_iam_role.prod.name
  policy_arn = aws_iam_policy.state_backend_prod.arn
}
