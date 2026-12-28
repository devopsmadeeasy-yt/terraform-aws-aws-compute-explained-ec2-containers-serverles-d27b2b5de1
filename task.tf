resource "aws_ecs_task_definition" "web" {
  family                   = "dme-dev-web"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  container_definitions = jsonencode([{
    name = "web", image = "nginx:1.28-alpine"
    essential = true
    portMappings = [{ containerPort = 80, protocol = "tcp" }]
  }])
}
