variable "project_id" {
  type        = string
  description = "ID del proyecto en Google Cloud Platform."
}

variable "region" {
  type        = string
  description = "Región de GCP donde se desplegará la infraestructura."
  default     = "europe-west1"
}

variable "service_name" {
  type        = string
  description = "Nombre asignado al servicio de Cloud Run."
  default     = "magic-portfolio"
}

variable "container_image" {
  type        = string
  description = "Ruta completa de la imagen de Docker en Artifact Registry."
}

variable "container_port" {
  type        = number
  description = "Puerto en el que escucha la aplicación dentro del contenedor."
  default     = 3000
}
