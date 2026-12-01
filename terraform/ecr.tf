resource "aws_ecr_repository" "myecr" {
  name                 = "My-First-repo"
  image_tag_mutability = "MUTABLE"
  tags = {
    name = "OnePlus"
    environment : "dev"

  }
}