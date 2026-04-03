output "job_id" {
  description = "The unique ID of the Dataflow job"
  value       = google_dataflow_flex_template_job.neo4j_job.job_id
}

output "job_status" {
  description = "The current state of the Dataflow job"
  value       = google_dataflow_flex_template_job.neo4j_job.state
}