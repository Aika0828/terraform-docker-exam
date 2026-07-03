terraform {
  required_providers {
    gitea = {
      source  = "go-gitea/gitea"
      version = "~> 0.7"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.0"
    }
  }
}

provider "gitea" {
  base_url = var.gitea_base_url
  token    = var.gitea_token
}

provider "docker" {}

resource "gitea_repository" "terraform_docker_exam" {
  username  = var.gitea_owner
  name      = var.repo_name
  private   = var.repo_private
  auto_init = false
}

resource "gitea_repository_branch_protection" "main_protection" {
  username  = var.gitea_owner
  name      = gitea_repository.terraform_docker_exam.name
  rule_name = var.protected_branch

  enable_push                     = true
  required_approvals              = var.required_approvals
  dismiss_stale_approvals         = true
  block_merge_on_rejected_reviews = true
}

module "docker_app" {
  source = "./modules/docker-app"

  network_name                   = var.network_name
  volume_name                    = var.volume_name
  nginx_image                    = var.nginx_image
  nginx_container_name           = var.nginx_container_name
  nginx_host_port                = var.nginx_host_port
  nginx_volume_mount_path        = var.nginx_volume_mount_path
  curl_image                     = var.curl_image
  health_checker_container_name  = var.health_checker_container_name
  container_labels               = var.container_labels
}