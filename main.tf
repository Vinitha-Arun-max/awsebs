resource "aws_ebs_volume" "example" {
 availability_zone = "us-east-1a"
 type = "gp3"
 size = 10
 encrypted = "true"
}

resource "aws_volume_attachment" "ec2_attachment" {
 device_name = "/dev/sdf" # or "/dev/xvdf"
 volume_id = aws_ebs_volume.example.id
 instance_id = var.instance_id
 force_detach = true

}
