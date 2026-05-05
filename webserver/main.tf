resource "aws_instance" "this" {
  ami                  = data.aws_ami.app.id
  instance_type        = "t2.micro"
  iam_instance_profile = "infra-deployer"
  key_name             = "jenkins"
  user_data            = data.template_file.userdata.rendered
  tags                 = { Name = "web-server" }
}