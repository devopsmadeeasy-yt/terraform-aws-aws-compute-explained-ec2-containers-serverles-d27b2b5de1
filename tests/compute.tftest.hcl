mock_provider "aws" {}

run "fargate_task_contract" {
  command = plan
  assert {
    condition = (
      contains(aws_ecs_task_definition.web.requires_compatibilities, "FARGATE") &&
      aws_ecs_task_definition.web.network_mode == "awsvpc" &&
      aws_ecs_task_definition.web.cpu == "256" &&
      aws_ecs_task_definition.web.memory == "512"
    )
    error_message = "Expected Fargate, awsvpc, 256 CPU units and 512 MiB."
  }
  assert {
    condition = (
      jsondecode(aws_ecs_task_definition.web.container_definitions)[0].image == "nginx:1.28-alpine" &&
      jsondecode(aws_ecs_task_definition.web.container_definitions)[0].essential &&
      jsondecode(aws_ecs_task_definition.web.container_definitions)[0].portMappings[0].containerPort == 80
    )
    error_message = "Expected the specified web container and port."
  }
}
