# Vault'un GCS bucket'ına yazabilmesi için gereken IAM izni
resource "google_storage_bucket_iam_member" "vault_backup_storage_admin" {
  bucket = google_storage_bucket.vault_backup_bucket.name
  role   = "roles/storage.objectAdmin"
  
  
  member = "serviceAccount:project_id.svc.id.goog[namespace/service-account-name]"
}