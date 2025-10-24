variable "gcp_project_id" {
  description = "The GCP project ID where resources will be created."
  type        = string
}
variable "gcp_region" {
  description = "The GCP region where resources will be created."
  type        = string
  default     = "europe-west3"
}

variable "tf_runner_sa_name" {
  description = "The name of the Terraform runner service account."
  type        = string
  default     = "tf-runner-sa"
}
variable "tf_state_bucket_name" {
  description = "The name of the GCS bucket to store Terraform state."
  type        = string
}