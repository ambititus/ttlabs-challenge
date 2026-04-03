


data "aws_ami" "example" {
  name_regex       = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-20260313"
  owners           = ["099720109477"]

}

resource "aws_instance" "this" {
  ami = data.aws_ami.example.image_id
  instance_type = "t2.micro"
  #iam_instance_profile = aws_iam_instance_profile.test_profile.name
  #iam_instance_profile ="test_profile"
   iam_instance_profile = var.instance_profile

}




