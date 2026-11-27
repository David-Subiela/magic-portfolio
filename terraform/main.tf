# 1. Definición del Servicio Cloud Run
resource "google_cloud_run_v2_service" "magic_portfolio" {
  name     = var.service_name
  location = var.region
  ingress  = "INGRESS_TRAFFIC_ALL"

  template {
    containers {
      image = var.container_image

      ports {
        container_port = var.container_port
      }

      resources {
        limits = {
          cpu    = "1000m"
          memory = "512Mi"
        }
      }

      env {
        name  = "NODE_ENV"
        value = "production"
      }
    }
  }
}

# 2. Permiso de Acceso Público
resource "google_cloud_run_v2_service_iam_member" "public_access" {
  project  = google_cloud_run_v2_service.magic_portfolio.project
  location = google_cloud_run_v2_service.magic_portfolio.location
  name     = google_cloud_run_v2_service.magic_portfolio.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}