output "job_id" {
  description = "The unique ID of the Dataflow job"
  value       = module.neo4j_dataflow.job_id
}

output "job_status" {
  description = "The current state of the Dataflow job"
  value       = module.neo4j_dataflow.job_status
}