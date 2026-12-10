variable "github_repo" {
    description = "Repositorio autorizado en formato usuario/repo"
    type        = string
    default     = "salvadorbravo09/cloud-platform-foundation"
}

# 1. Registra a GitHub como proveedor de identidad OIDC en tu cuenta AWS
resource "aws_iam_openid_connect_provider" "github" {
    url             = "https://token.actions.githubusercontent.com"
    client_id_list  = ["sts.amazonaws.com"]
    thumbprint_list = ["6938fd4d98bab03faadb97b34396831e3780aea1", "1c58a3a8518e8759bf075b76b750d4f2df264fcd"]
}

# 2. Política de confianza: SOLO tu repositorio puede asumir este rol
data "aws_iam_policy_document" "github_assume_role" {
    statement {
        actions = ["sts:AssumeRoleWithWebIdentity"]
        effect  = "Allow"

        principals {
        type        = "Federated"
        identifiers = [aws_iam_openid_connect_provider.github.arn]
        }

        condition {
        test     = "StringEquals"
        variable = "token.actions.githubusercontent.com:aud"
        values   = ["sts.amazonaws.com"]
        }

        condition {
        test     = "StringLike"
        variable = "token.actions.githubusercontent.com:sub"
        values   = ["repo:${var.github_repo}:*"]
        }
    }
}

# 3. Rol IAM que usará GitHub Actions
resource "aws_iam_role" "github_actions" {
    name               = "github-actions-platform-role"
    assume_role_policy = data.aws_iam_policy_document.github_assume_role.json
}

# Permisos para gestionar la infra (en prod se acota por servicio)
resource "aws_iam_role_policy_attachment" "github_admin" {
    role       = aws_iam_role.github_actions.name
    policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

output "github_actions_role_arn" {
    description = "ARN del rol IAM para configurar en GitHub Actions"
    value       = aws_iam_role.github_actions.arn
}