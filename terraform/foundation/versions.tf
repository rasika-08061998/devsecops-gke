terraform {
  required_version = ">= 1.5"

  backend "gcs" {
    bucket = "devsecops-gke-17273-tfstate"
    prefix = "infra"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}
