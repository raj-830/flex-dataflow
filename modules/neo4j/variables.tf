variable "gcp_project_id" {
  type        = string
  description = "The GCP Project ID"
  default     = "easysaas-adc-demo"
}

variable "region" {
  type        = string
  description = "The GCP region for the Dataflow job"
  default     = "us-central1"
}

variable "job_name" {
  type        = string
  description = "The name of the Dataflow job"
  default     = "test-raj1"
}

variable "template_gcs_path" {
  type        = string
  description = "The GCS path to the Flex Template spec"
  default     = "gs://dataflow-templates-us-central1/latest/flex/Google_Cloud_to_Neo4j"
}

variable "network" {
  type        = string
  description = "The VPC network self-link"
  default     = "projects/easysaas-adc-demo/global/networks/default"
}

variable "subnetwork" {
  type        = string
  description = "The subnetwork self-link"
  default     = "regions/us-central1/subnetworks/dataflow"
}

variable "service_account_email" {
  type        = string
  description = "The service account email to run the Dataflow workers"
  default     = "infra-manager-sa@easysaas-adc-demo.iam.gserviceaccount.com"
}

variable "job_spec_uri" {
  type        = string
  description = "GCS path to the Neo4j job specification JSON"
  default     = "gs://raj-neo4j-temp-gcs/neo4j-temp.json"
}

variable "neo4j_connection_uri" {
  type        = string
  description = "GCS path to the Neo4j connection JSON"
  default     = "gs://raj-neo4j-temp-gcs/original_neo4j_connection.json"
}

variable "use_public_ips" {
  type        = string
  description = "Whether to use public IPs for workers"
  default     = "true"
}

variable "labels" {
  type        = map(string)
  description = "Labels to apply to the job"
  default = {
    "env" = "demo"
  }
}