resource "aws_instance" "this" {
    count = var.instance_count
    ami = var.ami
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    tags = {
        Name = "${var.env_name}-ec2-${count.index + 1}"
        Owner = "DevTeam"
        Env = var.env_name
    }
}
