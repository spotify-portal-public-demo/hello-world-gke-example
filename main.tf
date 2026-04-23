terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.30.0"
    }
  }

  backend "gcs" {
    bucket = "spotify-portal-public-demo-terraform"
    prefix = "hello-world-gke-test"
  }
}

provider "google" {
  project = "spotify-portal-public-demo"
  region  = "europe-west1"
}

resource "google_container_cluster" "hello-world-gke-test" {
  name = "hello-world-gke-test"

  location         = "europe-west1"
  enable_autopilot = true

  deletion_protection = true
}
