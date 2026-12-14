output "endpoint" {
  description = "Adresse de l'API du cluster"
  value       = kind_cluster.this.endpoint
}

output "client_certificate" {
  description = "Certificat client pour s'authentifier"
  value       = kind_cluster.this.client_certificate
  sensitive   = true
}

output "client_key" {
  description = "Clé privée associée au certificat client"
  value       = kind_cluster.this.client_key
  sensitive   = true
}

output "cluster_ca_certificate" {
  description = "Certificat de l'autorité du cluster"
  value       = kind_cluster.this.cluster_ca_certificate
}
