resource "aws_ecs_cluster" "main" { name = var.cluster_name }
resource "aws_ecs_task_definition" "app" {
  family                   = "hello-world-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = var.execution_role_arn
  container_definitions    = jsonencode([{
    name      = "hello-world",
    image     = "${var.ecr_url}:latest",
    essential = true,
    portMappings = [{ containerPort = 80, hostPort = 80 }]
  }])
}
resource "aws_ecs_service" "app_service" {
  name            = "hello-world-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app.arn
  desired_count   = 1
  launch_type     = "FARGATE"
  network_configuration {
    subnets         = var.subnets
    security_groups = [var.security_group]
    assign_public_ip = true
  }
}
