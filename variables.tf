variable "project_id" {
  description = "The GCP project ID where resources will be created"
  type        = string
}

variable "region" {
  description = "The GCP region where resources will be created"
  type        = string
  default     = "us-east4"
}

variable "zone" {
  description = "The GCP zone where the database will be created"
  type        = string
  default     = "us-east4-b"
}

variable "database_name" {
  description = "The name of the PostgreSQL database instance"
  type        = string
  default     = "postgres-minimal"
}

variable "user_name" {
  description = "The name of the default database user"
  type        = string
  default     = "postgres"
}

variable "authorized_networks" {
  description = "List of authorized networks that can access the database"
  type = list(object({
    name  = string
    value = string
  }))
  default = [
    {
      name  = "allow-all"
      value = "0.0.0.0/0"
    }
  ]

  validation {
    condition     = length(var.authorized_networks) > 0
    error_message = "At least one authorized network must be specified."
  }
}