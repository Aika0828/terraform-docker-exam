output "repository_clone_url" {
  description = "HTTP clone URL of the Gitea repository."
  value       = gitea_repository.terraform_docker_exam.clone_url
}

output "repository_html_url" {
  description = "Web URL of the Gitea repository."
  value       = gitea_repository.terraform_docker_exam.html_url
}

output "nginx_container_id" {
  description = "ID of the Nginx (exam-web-server) container."
  value       = module.docker_app.nginx_container_id
}

output "health_checker_container_id" {
  description = "ID of the health-checker (exam-health-checker) container."
  value       = module.docker_app.health_checker_container_id
}

output "network_id" {
  description = "ID of the exam-network Docker network."
  value       = module.docker_app.network_id
}