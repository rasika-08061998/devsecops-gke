resource "google_artifact_registry_repository" "shop" {
  repository_id = "shop"
  location      = "asia-south1"
  format        = "DOCKER"
  description   = "Docker images for the shop apps"

  docker_config {
    immutable_tags = true
  }
}
