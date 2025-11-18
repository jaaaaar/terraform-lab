output "config_file_path" {
  value = local_file.config.filename
}

output "config_file_id" {
  value = local_file.config.id
}

output "summary" {
  value = {
    app         = var.app_name
    environment = var.environment
    port        = var.port
    config_path = local_file.config.filename
  }
}
