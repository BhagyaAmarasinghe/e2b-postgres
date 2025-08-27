terraform {
  required_version = ">= 1.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.1"
    }
  }

  backend "gcs" {
    bucket = "cambio-ml-terraform-state"
    prefix = "postgres"
  }
}

provider "google" {
  project = "jovial-branch-470306-n9"
  region  = "us-east4"
}