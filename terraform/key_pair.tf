resource "aws_key_pair" "deployforge" {
  key_name   = "deployforge-ec2-key"
  public_key = file("/home/atharv/.ssh/deployforge_ec2.pub")
}
