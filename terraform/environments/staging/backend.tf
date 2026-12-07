terraform {
  backend "s3" {
    bucket         = "ci-cd-terraform-state-866017705835"
    key            = "staging/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}