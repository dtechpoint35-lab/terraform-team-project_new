resource "aws_security_group" "demo" {

  name = "terraform-demo-sg"

  ingress {

    from_port = 22

    to_port = 22

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }

}
module "security_groups" {

  source = "./modules/security_groups"

  sg_name      = "terraform-team-sg"
  allowed_cidr = ["0.0.0.0/0"]
}

module "ec2" {

  source = "./modules/ec2"

  ami_id            = "ami-01a00762f46d584a1"
  instance_type     = "t3.micro"
  instance_name     = "terraform-team-server"

  security_group_id = module.security_groups.security_group_id
}