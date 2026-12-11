terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.8.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.12.0"
    }
  }
  backend "gcs" {
    bucket  = "gcs_bucket_name" 
    prefix  = "terraform/state"
  }
}
provider "google" {
  project = "project_id"
  region  = "us-central1"
  zone    = "us-central1-a"
}
data "google_client_config" "default" {}

data "google_container_cluster" "inosis_cluster" {
  name     = "inosis-gke-cluster"
  location = "us-central1-a" 
}
provider "kubernetes" {
  host                   = "https://${data.google_container_cluster.inosis_cluster.endpoint}"
  token                  = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(data.google_container_cluster.inosis_cluster.master_auth[0].cluster_ca_certificate)
}

provider "helm" {
  kubernetes {
    host                   = "https://${data.google_container_cluster.inosis_cluster.endpoint}"
    token                  = data.google_client_config.default.access_token
    cluster_ca_certificate = base64decode(
      data.google_container_cluster.inosis_cluster.master_auth[0].cluster_ca_certificate
    )
  }
}