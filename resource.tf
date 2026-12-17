resource "aws_instance" "ec2"{
    ami = "ami-088eb9d59b000755d"
    instance_type = "t3.micro"
    key_name = "pranit"
    vpc_security_group_ids = ["sg-0106640d50bc43bb3"]
    root_block_device{
        volume_size = 8
        volume_type = "gp3"
    }
    tags = {
        Name = "my-server"
    }
}





resource "aws_s3_bucket" "s3"{
    bucket = "pranitcloud.space"
    tags = {
        Name = "pranitcloud.space"
    }
}
