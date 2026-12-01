resource "aws_instance" "myserver" {
  tags = {
    Name = "project-server"
  }
  ami                    = var.ami_id
  vpc_security_group_ids = [aws_security_group.mysg.id]
  subnet_id              = aws_subnet.my_subnet.id
  instance_type          = var.itype
  key_name               = "sateeshkey"
  root_block_device {
    volume_size = 25
  }
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
}