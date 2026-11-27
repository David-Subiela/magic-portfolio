output "service_url" {
  value       = google_cloud_run_v2_service.magic_portfolio.uri
  description = "URL pública de acceso al servicio desplegado en Cloud Run."
}