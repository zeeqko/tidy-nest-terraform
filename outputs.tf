output "item_images_bucket_name" {
  description = "Name of the item-images R2 bucket."
  value       = cloudflare_r2_bucket.item_images.name
}

output "item_images_bucket_endpoint" {
  description = "S3-compatible endpoint for the bucket (use with R2 access keys in the backend)."
  value       = "https://${var.cloudflare_account_id}.r2.cloudflarestorage.com/${cloudflare_r2_bucket.item_images.name}"
}
