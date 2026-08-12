terraform {
  backend "s3" {
    bucket         = "ai-platform-tfstate-536898553689"
    key            = "stacks/b4c69d80-57e4-45e2-9f34-3efaf85c67c6/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "ai-platform-tfstate-lock"
    encrypt        = true
  }
}
