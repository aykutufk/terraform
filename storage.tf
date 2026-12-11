resource "google_storage_bucket" "vault_backup_bucket" {
  name          = "gcs_bucket_name"
  location      = "us-central1"
  force_destroy = true

  uniform_bucket_level_access = true  # 👈 EKLE

  versioning {
    enabled = true
  }
}