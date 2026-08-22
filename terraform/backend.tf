terraform {
  backend "s3" {
    bucket         = "ai-platform-tfstate-536898553689"
    key            = "C&CA/dev/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "ai-platform-tfstate-lock"
  }
}
