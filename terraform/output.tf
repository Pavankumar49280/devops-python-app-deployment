output "public_ip" {
  value = aws_instance.myserver.public_ip
}

output "instance_id" {
  value = aws_instance.myserver.id
}

output "ecr_repository_url" {
  value = aws_ecr_repository.myecr.repository_url
}