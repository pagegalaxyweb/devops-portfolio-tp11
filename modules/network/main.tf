resource "docker_network" "app_network" {
  name = "${var.project_name}-app-${var.environment}"
  labels {
    label = "managed-by"
    value = "terraform"
  }
  labels {
    label = "environment"
    value = var.environment
  }
}

resource "docker_network" "monitoring_network" {
  name = "${var.project_name}-monitoring-${var.environment}"
  labels {
    label = "managed-by"
    value = "terraform"
  }
  labels {
    label = "environment"
    value = var.environment
  }
}
