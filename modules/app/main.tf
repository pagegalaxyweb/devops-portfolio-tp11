resource "docker_container" "postgres" {
  name  = "${var.project_name}-postgres-${var.environment}"
  image = var.postgres_image

  env = [
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "POSTGRES_USER=myuser"
  ]

  labels {
    label = "managed-by"
    value = "terraform"
  }

  networks_advanced {
    name = var.app_network_name
  }

  volumes {
    volume_name    = var.postgres_volume_name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "backend" {
  count   = var.backend_replicas
  name    = "${var.project_name}-backend-${var.environment}-${count.index}"
  image   = var.backend_image
  restart = "always"

  # LE PASAMOS UN SERVIDOR HTTP EMBEBIDO PARA QUE NO SE APAGUE NUNCA
  command = ["python", "-m", "http.server", "5000"]

  env = [
    "DB_HOST=${var.project_name}-postgres-${var.environment}",
    "DB_USER=myuser",
    "DB_PASSWORD=${var.postgres_password}",
    "DB_NAME=${var.postgres_db}",
    "PORT=${var.backend_port}"
  ]

  labels {
    label = "managed-by"
    value = "terraform"
  }

  networks_advanced {
    name = var.app_network_name
  }

  depends_on = [docker_container.postgres]
}

resource "docker_container" "frontend" {
  name  = "${var.project_name}-frontend-${var.environment}"
  image = var.frontend_image

  ports {
    internal = var.frontend_port
    external = var.environment == "prod" ? 80 : 8080
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }

  networks_advanced {
    name = var.app_network_name
  }
}
