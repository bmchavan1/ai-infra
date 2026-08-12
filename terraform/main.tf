data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "main" {
  name        = "ai-platform-instance-sg"
  description = "Security group for ai-platform-instance"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ai-platform-instance-sg"
    Portfolio = "C&CA"
    Environment = "dev"
    ManagedBy = "ai-platform-agentic"
  }
}

resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.main.id]

  tags = {
    Name = "ai-platform-instance"
    Portfolio = "C&CA"
    Environment = "dev"
    ManagedBy = "ai-platform-agentic"
  }
}

output "resource_id" {
  value = aws_instance.main.id
}

output "resource_arn" {
  value = aws_instance.main.arn
}
