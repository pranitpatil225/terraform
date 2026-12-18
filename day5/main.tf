data "aws_vpc" "my_vpc" {
    default = true
  
}

resource "aws_lb_target_group" "tg" {
    name = "tg"
    port = 80
    protocol = "HTTP"
    vpc_id = data.aws_vpc.my_vpc.id
    health_check {
      path = "/"
    }
  
}

resource "aws_security_group" "my_sg" {
    name = "my_sg"
    description = "my_sg"
    vpc_id = data.aws_vpc.my_vpc.id


    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    

    }


    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    

    }
  
}


resource "aws_lb" "alb" {
    load_balancer_type = "application"
    internal = false
    security_groups = [aws_security_group.my_sg]
    subnets = [
        "subnet-00bb24ffe07c31adc",
        "subnet-0507f0d1a718c95ff"
        ]
    tags = {
        Name = "alb"
      
    }

  
}



resource "aws_lb_listener" "lb_listener" {
    port = 80
    protocol = "HTTP"
    load_balancer_arn = aws_lb.alb.arn
    default_action {
      type = "forward"
      target_group_arn = aws_lb_target_group.tg.arn 
    }
  
}



resource "aws_launch_template" "lt" {
    name_prefix = "webtemplate"
    image_id = "ami-0ce32a2be76e12a33"
    key_name = "aws"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.my_sg.id]
    user_data = filebase64("./user_data.sh")
}



resource "aws_autoscaling_group" "ASG" {
    name = "asg"
    desired_capacity = 2
    min_size = 1
    max_size = 5
    health_check_type = "ELB"
    vpc_zone_identifier = ["subnet-00bb24ffe07c31adc","subnet-0507f0d1a718c95ff"]
    target_group_arns = [aws_lb_target_group.tg.arn]


    launch_template {
        id = aws_launch_template.lt.id
        version = "$Latest"
      
    }

}  