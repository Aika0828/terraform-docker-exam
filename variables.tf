variable "gitea_base_url" {
  description = "Base URL of the Gitea server."
  type        = string
}

variable "gitea_token" {
  description = "Gitea API access token used to authenticate the Gitea provider."
  type        = string
  sensitive   = true
}

variable "gitea_owner" {
  description = "Gitea username (or organization) that will own the repository."
  type        = string
}

variable "repo_name" {
  description = "Name of the Gitea repository to create."
  type        = string
  default     = "terraform-docker-exam"
}

variable "repo_private" {
  description = "Whether the created repository is private."
  type        = bool
  default     = true
}

variable "protected_branch" {
  description = "Name (pattern) of the branch to protect."
  type        = string
  default     = "main"
}

variable "required_approvals" {
  description = "Minimum number of approving reviews required on the protected branch."
  type        = number
  default     = 1
}

variable "network_name" {
  description = "Name of the Docker network created for the exam containers."
  type        = string
  default     = "exam-network"
}

variable "volume_name" {
  description = "Name of the Docker volume mounted into the Nginx container."
  type        = string
  default     = "exam-web-data"
}

variable "nginx_image" {
  description = "Nginx image to pull (name:tag)."
  type        = string
  default     = "nginx:1.27.4"
}

variable "nginx_container_name" {
  description = "Name of the Nginx container."
  type        = string
  default     = "exam-web-server"
}

variable "nginx_host_port" {
  description = "Host port mapped to the Nginx container's port 80. Must be between 1024 and 65535."
  type        = number
  default     = 8081

  validation {
    condition     = var.nginx_host_port >= 1024 && var.nginx_host_port <= 65535
    error_message = "nginx_host_port must be between 1024 and 65535."
  }
}

variable "nginx_volume_mount_path" {
  description = "Path inside the Nginx container where the exam-web-data volume is mounted."
  type        = string
  default     = "/var/cache/nginx"
}

variable "curl_image" {
  description = "curl image to pull (name:tag) for the health-checker container."
  type        = string
  default     = "curlimages/curl:8.17.0"
}

variable "health_checker_container_name" {
  description = "Name of the health-checker container."
  type        = string
  default     = "exam-health-checker"
}

variable "container_labels" {
  description = "Labels applied to every container created by the docker-app module."
  type        = map(string)
  default = {
    project     = "devops-exam"
    environment = "development"
    managed-by  = "terraform"
  }
}