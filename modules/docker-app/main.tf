terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.0"
    }
  }
}

resource "docker_network" "exam_network" {
  name = var.network_name
}

resource "docker_volume" "exam_web_data" {
  name = var.volume_name
}

resource "docker_image" "nginx" {
  name = var.nginx_image
}

resource "docker_container" "nginx" {
  name  = var.nginx_container_name
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.nginx_host_port
  }

  networks_advanced {
    name = docker_network.exam_network.name
  }

  volumes {
    volume_name    = docker_volume.exam_web_data.name
    container_path = var.nginx_volume_mount_path
  }

  healthcheck {
    test         = ["CMD", "curl", "-f", "http://localhost:80/"]
    interval     = "10s"
    timeout      = "5s"
    retries      = 3
    start_period = "5s"
  }

  dynamic "labels" {
    for_each = var.container_labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}

resource "docker_image" "curl" {
  name = var.curl_image
}

resource "docker_container" "health_checker" {
  name  = var.health_checker_container_name
  image = docker_image.curl.image_id

  networks_advanced {
    name = docker_network.exam_network.name
  }

  command = [
    "sh",
    "-c",
    "while true; do curl -sf http://${var.nginx_container_name}:80 || echo 'Health check failed'; sleep 30; done",
  ]

  depends_on = [docker_container.nginx]

  dynamic "labels" {
    for_each = var.container_labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}