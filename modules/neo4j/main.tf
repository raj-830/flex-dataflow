

# The Dataflow Job using variables
resource "google_dataflow_flex_template_job" "neo4j_job" {
  provider = google-beta

  project = var.gcp_project_id
  region  = var.region
  name    = var.job_name

  container_spec_gcs_path = var.template_gcs_path
  service_account_email   = var.service_account_email
  
  # Network Configuration
  network    = var.network
  subnetwork = var.subnetwork

  parameters = {
    jobSpecUri         = var.job_spec_uri
    neo4jConnectionUri = var.neo4j_connection_uri
    usePublicIps       = var.use_public_ips
  }

  labels    = var.labels
  on_delete = "cancel"
}