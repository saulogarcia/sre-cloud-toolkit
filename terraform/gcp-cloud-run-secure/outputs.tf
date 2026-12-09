output "service_url" {
  description = "Deployed Cloud Run service URL"
  value       = google_cloud_run_v2_service.app.uri
}

output "service_account_email" {
  description = "Dedicated least-privilege runtime service account"
  value       = google_service_account.run_sa.email
}

output "vpc_name" {
  description = "Created VPC network name"
  value       = google_compute_network.vpc.name
}
