resource "aws_ecr_repository" "myecr" {
  name                 = "my-first-repo"
  image_tag_mutability = "MUTABLE"
  tags = {
    Name = "my-first-repo"
    Environment : "dev"

  }
}