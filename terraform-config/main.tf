terraform {
  required_providers {
    minikube = {
      source  = "scott-the-programmer/minikube"
      version = "0.8.1"
    }
  }
}

provider "minikube" {
  kubernetes_version = "v1.36.3"
}

resource "minikube_cluster" "minikube_docker" {
  driver = "docker"
  cluster_name = "python-backend"
  addons = [
    "default-storageclass",
    "storage-provisioner"
  ]
}
