resource "aws_launch_template" "edwynow_lt" {
  name_prefix   = "edwynow-lt-"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [
    aws_security_group.edwynow_ha_sg.id
  ]
  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_s3_profile.name
  }

     user_data = filebase64("userdata.sh")
     tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "edwynow-ha-app"
}
     }
}

resource "aws_autoscaling_group" "edwynow_asg" {
  name_prefix         = "edwynow-ha-asg-"

  min_size            = 3
  max_size            = 6
  desired_capacity    = 3

  vpc_zone_identifier = var.subnet_ids
  
  launch_template {
    id      = aws_launch_template.edwynow_lt.id
    version = "$Latest"
  }

  health_check_type         = "EC2" 
  health_check_grace_period = 300
  target_group_arns          = [aws_lb_target_group.edwynowltd_app_tg.arn]

  tag {
    key                 = "Name"
    value               = "edwynow-ha-app"
    propagate_at_launch = true
  }
}