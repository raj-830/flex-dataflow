# Dataflow Neo4j Ingestion Pipeline

This Terraform project automates the deployment of a Google Cloud Dataflow Flex Template to ingest data from Google Cloud sources into a Neo4j Graph Database.

## Project Structure

The project is organized into a root module and a reusable child module:

* **Root Module**: Handles provider configuration and environment-specific inputs.
* **Child Module (`./modules/neo4j`)**: Contains the resource logic for the Dataflow Flex Template job.

## Prerequisites

* **Terraform**: `v1.3.0` or higher.
* **Google Provider**: `v5.41.0` or higher.
* **Google Beta Provider**: `v5.41.0` or higher.
* **GCP Permissions**: The execution identity requires `roles/dataflow.admin`, `roles/compute.networkUser`, and `roles/iam.serviceAccountUser`.

## Usage

1.  **Initialize the project:**
    ```bash
    terraform init -upgrade
    ```

2.  **Configure your variables:**
    Create a `terraform.tfvars` file and provide your specific project details:
    ```hcl
    gcp_project_id        = "easysaas-adc-demo"
    region                = "us-central1"
    job_name              = "test-raj1"
    service_account_email = "infra-manager-sa@easysaas-adc-demo.iam.gserviceaccount.com"
    job_spec_uri          = "gs://raj-neo4j-temp-gcs/neo4j-temp.json"
    neo4j_connection_uri  = "gs://raj-neo4j-temp-gcs/original_neo4j_connection.json"
    ```

3.  **Deploy the job:**
    ```bash
    terraform plan
    terraform apply
    ```

## Input Variables

| Name | Description | Type | Default |
| :--- | :--- | :--- | :--- |
| `gcp_project_id` | The GCP Project ID | `string` | `easysaas-adc-demo` |
| `region` | The GCP region for the Dataflow job | `string` | `us-central1` |
| `job_name` | The name of the Dataflow job | `string` | `test-raj1` |
| `template_gcs_path` | GCS path to the Flex Template spec | `string` | `gs://dataflow-templates-us-central1/latest/flex/Google_Cloud_to_Neo4j` |
| `network` | The VPC network self-link | `string` | `projects/easysaas-adc-demo/global/networks/default` |
| `subnetwork` | The subnetwork self-link | `string` | `regions/us-central1/subnetworks/dataflow` |
| `service_account_email` | Worker service account | `string` | `infra-manager-sa@...` |
| `job_spec_uri` | Path to Neo4j job spec JSON | `string` | `gs://.../neo4j-temp.json` |
| `neo4j_connection_uri` | Path to Neo4j connection JSON | `string` | `gs://.../original_neo4j_connection.json` |
| `use_public_ips` | Use public IPs for workers | `string` | `true` |
| `labels` | Labels to apply to the job | `map(string)` | `{ "env" = "demo" }` |

## Output Variables

| Name | Description | Source |
| :--- | :--- | :--- |
| `dataflow_job_id` | Unique ID of the Dataflow job | `module.neo4j_dataflow.job_id` |
| `dataflow_job_status` | Current state of the job | `module.neo4j_dataflow.job_status` |

## Lifecycle Management

* **Job Termination**: Running `terraform destroy` will trigger the `on_delete = "cancel"` behavior, stopping the Dataflow job in the GCP console immediately.
* **Updates**: Changing parameters in `terraform.tfvars` and running `terraform apply` will cause Terraform to stop the current job and create a new one to reflect the changes.