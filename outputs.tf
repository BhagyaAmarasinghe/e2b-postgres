output "instance_name" {
  description = "The name of the PostgreSQL instance"
  value       = module.postgresql_db.instance_name
}

output "instance_connection_name" {
  description = "The connection name of the PostgreSQL instance for Cloud SQL Proxy"
  value       = module.postgresql_db.instance_connection_name
}

output "public_ip_address" {
  description = "The public IP address of the PostgreSQL instance"
  value       = module.postgresql_db.public_ip_address
}

output "private_ip_address" {
  description = "The private IP address of the PostgreSQL instance"
  value       = module.postgresql_db.private_ip_address
}

output "database_version" {
  description = "The PostgreSQL database version"
  value       = "POSTGRES_15"
}

output "region" {
  description = "The region where the PostgreSQL instance is deployed"
  value       = var.region
}

output "zone" {
  description = "The zone where the PostgreSQL instance is deployed"
  value       = var.zone
}

output "database_name" {
  description = "The name of the default database"
  value       = var.database_name
}

output "user_name" {
  description = "The name of the default database user"
  value       = var.user_name
}

output "secret_manager_secret_id" {
  description = "The ID of the Secret Manager secret containing the database password"
  value       = google_secret_manager_secret.postgres_password.secret_id
}

output "secret_manager_secret_name" {
  description = "The full resource name of the Secret Manager secret"
  value       = google_secret_manager_secret.postgres_password.name
}

output "connection_string" {
  description = "Example connection string (without password)"
  value       = "postgresql://${var.user_name}:[PASSWORD]@${module.postgresql_db.public_ip_address}:5432/${var.database_name}"
  sensitive   = false
}

output "cost_optimization_notes" {
  description = "Notes about cost optimization settings applied"
  value = {
    tier                   = "db-f1-micro (smallest available)"
    disk_type              = "PD_HDD (cheapest disk type)"
    disk_size              = "10GB (minimum size)"
    disk_autoresize        = "disabled"
    point_in_time_recovery = "disabled"
    backup_retention       = "1 backup only"
    max_connections        = "25 (minimal)"
    shared_buffers         = "32MB (minimal)"
    deletion_protection    = "disabled (for dev environment)"
  }
}