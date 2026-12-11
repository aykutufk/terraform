resource "google_container_cluster" "inosis_cluster" {
  name     = "inosis-gke-cluster"
  location = "us-central1-a"
  deletion_protection = false
  workload_identity_config {
    workload_pool = "project_id"
  }
  
 
  remove_default_node_pool = true
  initial_node_count       = 1
  network                  = google_compute_network.inosis_vpc.id
  subnetwork               = google_compute_subnetwork.inosis_subnet.id
  private_cluster_config {
    enable_private_nodes    = true        
    enable_private_endpoint = false       
    master_ipv4_cidr_block  = "172.16.0.0/28" 
  }
}

resource "google_container_node_pool" "app_pool" {
  name       = "inosis-app-pool-v2"
  location   = "us-central1-a"
  cluster    = google_container_cluster.inosis_cluster.name
  node_count = 2 

  node_config {
    machine_type = "e2-standard-2"
    preemptible  = true
    disk_size_gb = 30
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
      workload_metadata_config {
      mode = "GKE_METADATA"
    }
    labels = {
      layer = "application"
    }
  }
}

resource "google_container_node_pool" "db_pool" {
  name       = "inosis-db-pool"
  location   = "us-central1-a"
  cluster    = google_container_cluster.inosis_cluster.name
  node_count = 

  node_config {
    machine_type = "e2-standard-2"
    preemptible  = true
    disk_size_gb = 30
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]

    labels = {
      layer = "database"
    }

  
    taint {
      key    = "database"
      value  = "true"
      effect = "NO_SCHEDULE"
    }
  }
}