
# Generate a random password for the database
resource "random_password" "postgres_password" {
  length  = 16
  special = true
}

# Store the password in Google Secret Manager
resource "google_secret_manager_secret" "postgres_password" {
  secret_id = "${var.database_name}-password"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "postgres_password" {
  secret      = google_secret_manager_secret.postgres_password.id
  secret_data = random_password.postgres_password.result
}

# Create the PostgreSQL database using the official module
module "postgresql_db" {
  source  = "terraform-google-modules/sql-db/google//modules/postgresql"
  version = "~> 26.1"

  name                 = var.database_name
  project_id           = var.project_id
  region               = var.region
  zone                 = var.zone
  random_instance_name = true

  # Minimal configuration for cost optimization
  database_version = "POSTGRES_15"
  tier             = "db-f1-micro" # Smallest available tier

  # Disk configuration - minimal size
  disk_type       = "PD_HDD" # Cheapest disk type
  disk_size       = 10       # Minimum disk size (10GB)
  disk_autoresize = false    # Disable auto-resize to control costs

  # Backup configuration - minimal for cost
  backup_configuration = {
    enabled                        = true
    start_time                     = "02:00"
    location                       = var.region
    point_in_time_recovery_enabled = false # Disable PITR to reduce costs
    transaction_log_retention_days = 1     # Minimum retention
    retained_backups               = 1     # Keep only 1 backup
    retention_unit                 = "COUNT"
  }

  # Maintenance window
  maintenance_window_hour         = 2
  maintenance_window_day          = 1
  maintenance_window_update_track = "stable"

  # Network configuration
  ip_configuration = {
    ipv4_enabled        = true
    private_network     = null
    require_ssl         = false
    allocated_ip_range  = null
    authorized_networks = var.authorized_networks
  }

  # Database flags optimized for db-f1-micro performance
  database_flags = [
    {
      name  = "max_connections"
      value = "50" # Optimized for micro instance
    },
    {
      name  = "shared_buffers"
      value = "16384" # 128MB (25% of 0.6GB RAM)
    },
    {
      name  = "effective_cache_size"
      value = "49152" # 384MB (64% of 0.6GB RAM)
    },
    {
      name  = "work_mem"
      value = "2048" # 16MB per connection
    },
    {
      name  = "maintenance_work_mem"
      value = "8192" # 64MB for maintenance
    },
    {
      name  = "random_page_cost"
      value = "4.0" # Optimized for HDD
    },
    {
      name  = "effective_io_concurrency"
      value = "1" # HDD setting
    },
    {
      name  = "checkpoint_completion_target"
      value = "0.7" # Spread checkpoints
    },
    {
      name  = "wal_buffers"
      value = "512" # 4MB WAL buffers
    }
  ]

  # User configuration
  user_name     = var.user_name
  user_password = random_password.postgres_password.result

  # Additional users
  additional_users = []

  # Additional databases
  additional_databases = [
    {
      name      = var.database_name
      charset   = "UTF8"
      collation = "en_US.UTF8"
    }
  ]

  # Deletion protection
  deletion_protection = false # Allow deletion for development

  # Enable APIs (will be created if they don't exist)
  enable_default_db   = true
  enable_default_user = true

  depends_on = [
    google_secret_manager_secret_version.postgres_password
  ]
}