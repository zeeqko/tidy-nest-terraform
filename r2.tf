# R2 bucket for user-uploaded item photos (served to the app via the backend).
resource "cloudflare_r2_bucket" "item_images" {
  account_id    = var.cloudflare_account_id
  name          = var.item_images_bucket_name
  location      = var.r2_location
  storage_class = "Standard"
}
