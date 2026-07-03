variable "network_name" {
  type        = string
  description = "Name of the Docker network shared by the Nginx and health-checker containers."
}

variable "volume_name" {
  type        = string
  description = "Name of the Docker volume mounted into the Nginx container."
}

variable "nginx_image" {
  type        = string
  description = "Nginx image to pull (name:tag)."
}

variable "nginx_container_name" {
  type        = string
  description = "Name of the Nginx container."
}

variable "nginx_host_port" {
  type        = number
  description = "Host port mapped to the Nginx container's port 80. Must be between 1024 and 65535."

  validation {
    condition     = var.nginx_host_port >= 1024 && var.nginx_host_port <= 65535
    error_message = "nginx_host_port must be between 1024 and 65535."
  }
}

variable "nginx_volume_mount_path" {
  type        = string
  description = "Path inside the Nginx container where the exam-web-data volume is mounted."
}

variable "curl_image" {
  type        = string
  description = "curl image to pull (name:tag) for the health-checker container."
}

variable "health_checker_container_name" {
  type        = string
  description = "Name of the health-checker container."
}

variable "container_labels" {
  type        = map(string)
  description = "Labels applied to every container created by this module."
}