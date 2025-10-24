resource "google_storage_bucket" "tf_state_bucket" {
  name     = var.tf_state_bucket_name
  location = var.gcp_region
  project = var.gcp_project_id
  storage_class = "STANDARD"
  uniform_bucket_level_access = true
  versioning {
    enabled = true
  }
  lifecycle {
    prevent_destroy = true
  }
  
}
resource "google_service_account" "tf_runner_sa" {
  account_id   = var.tf_runner_sa_name
  display_name = "Terraform Runner Service Account"
  project = var.gcp_project_id
}
resource "google_project_iam_member" "tf_runner_state_access" {
  project = var.gcp_project_id
  role    = "roles/storage.objectAdmin"
  member  = google_service_account.tf_runner_sa.member
}