output "gke_cluster_name" {
  value       = google_container_cluster.hello-world-gke-test.name
  description = "GKE Cluster Name"
}

output "gke_cluster_endpoint" {
  value       = google_container_cluster.hello-world-gke-test.endpoint
  description = "GKE Cluster Endpoint"
}
