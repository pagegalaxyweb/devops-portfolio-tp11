output "postgres_volume_name" {
  value = docker_volume.postgres_volume.name
}

output "grafana_volume_name" {
  value = docker_volume.grafana_volume.name
}

output "prometheus_volume_name" {
  value = docker_volume.prometheus_volume.name
}
