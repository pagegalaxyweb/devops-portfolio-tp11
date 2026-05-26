resource "docker_volume" "postgres_volume" {
  name = "${var.project_name}-postgres-${var.environment}"
  labels {
    label = "managed-by"
    value = "terraform"
  }
}

resource "docker_volume" "grafana_volume" {
  name = "${var.project_name}-grafana-${var.environment}"
  labels {
    label = "managed-by"
    value = "terraform"
  }
}

resource "docker_volume" "prometheus_volume" {
  name = "${var.project_name}-prometheus-${var.environment}"
  labels {
    label = "managed-by"
    value = "terraform"
  }
}
