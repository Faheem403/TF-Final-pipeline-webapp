provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "linux_vm" {
  ami             = "ami-083cf4acad89c8905" #ami id keeps changing
  instance_type   = "c7i.xlarge"
  key_name        = "DevOps"
  security_groups = ["sniffer-sg"]
  user_data       = file("install-jenkins-k8s-docker-ubuntu.sh")
  root_block_device {
    volume_size           = 100
    volume_type           = "gp3"
    delete_on_termination = true
  }
  tags = {
    Name = "Pipeline-server"
  }
}
