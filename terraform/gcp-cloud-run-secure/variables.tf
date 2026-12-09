variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region for all resources"
  type        = string
  default     = "us-central1"
}

variable "service_name" {
  description = "Base name for Cloud Run service and supporting network resources"
  type        = string
  default     = "secure-app"
}

variable "subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.10.0.0/24"
}

variable "container_image" {
  description = "Container image URI (e.g., Artifact Registry image)"
  type        = string
}

variable "container_port" {
  description = "Port exposed by the container"
  type        = number
  default     = 8080
}

variable "ingress_mode" {
  description = "Cloud Run ingress setting"
  type        = string
  default     = "INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER"
}

variable "min_instances" {
  description = "Minimum Cloud Run instances (0 for FinOps scale-to-zero)"
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Maximum Cloud Run instances"
  type        = number
  default     = 5
}

variable "cpu_limit" {
  description = "CPU limit per container instance"
  type        = string
  default     = "1"
}

variable "memory_limit" {
  description = "Memory limit per container instance"
  type        = string
  default     = "512Mi"
}
