# Calling the child module
module "neo4j_dataflow" {
  source = "./modules/neo4j"

  gcp_project_id        = var.gcp_project_id
  region                = var.region
  job_name              = var.job_name
  template_gcs_path     = var.template_gcs_path
  network               = var.network
  subnetwork            = var.subnetwork
  service_account_email = var.service_account_email
  job_spec_uri          = var.job_spec_uri
  neo4j_connection_uri  = var.neo4j_connection_uri
  use_public_ips        = var.use_public_ips
  labels                = var.labels
}