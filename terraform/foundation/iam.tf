import {
  to = google_service_account.github_ci
  id = "projects/devsecops-gke-17273/serviceAccounts/github-ci@devsecops-gke-17273.iam.gserviceaccount.com"
}

resource "google_service_account" "github_ci" {
  account_id   = "github-ci"
  display_name = "GitHub Actions CI"
}

resource "google_artifact_registry_repository_iam_member" "github_ci_push" {
  location   = google_artifact_registry_repository.shop.location
  repository = google_artifact_registry_repository.shop.name
  role       = "roles/artifactregistry.writer"
  member     = "serviceAccount:${google_service_account.github_ci.email}"
}
