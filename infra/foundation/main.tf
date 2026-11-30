provider "aws" {
  region = "eu-north-1"

  default_tags {
    tags = {
      Project   = "wildroutes"
      Layer     = "foundation"
      ManagedBy = "terraform"
    }
  }
}

data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "caller_arn" {
  value = data.aws_caller_identity.current.arn
}