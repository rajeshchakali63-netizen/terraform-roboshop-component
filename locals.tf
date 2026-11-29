locals {
  private_subnet_id = split(",", data.aws_ssm_parameter.private_subnet_id.value)[0]
  private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_id.value)
  sg_id = data.aws_ssm_parameter.sg_id.value
  vpc_id = data.aws_ssm_parameter.vpc_id.value
  frontend_alb_listener_arn = data.aws_ssm_parameter.frontend_alb_listener_arn.value
  backend_alb_listener_arn = data.aws_ssm_parameter.backend_alb_listener_arn.value
  ami_id = data.aws_ami.joindevops.id
  common_name = "${var.project}-${var.environment}"
  common_tags = {
    Project = var.project
    Environment =var.environment
    Terraform = "true"
  }
  host_header = var.component =="frontend" ? "${var.project}-${var.environment}.${var.domain_name}" : "${var.component}.backend-alb-${var.environment}.${var.domain_name}"
}