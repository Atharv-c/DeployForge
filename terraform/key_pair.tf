resource "aws_key_pair" "deployforge" {
  key_name   = "deployforge-ec2-key"
  public_key = var.ssh_public_key
}
