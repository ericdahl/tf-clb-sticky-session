provider "aws" {
  region = "us-east-1"
}

resource "aws_ecs_cluster" "default" {
  name = var.cluster_name

  tags = {
    ClusterName = var.cluster_name
  }
}

data "aws_ssm_parameter" "ecs" {
  name = "/aws/service/ecs/optimized-ami/amazon-linux-2023/recommended/image_id"
}

