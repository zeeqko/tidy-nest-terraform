variable "cloudflare_account_id" {
  description = "Cloudflare account ID (dash.cloudflare.com -> right sidebar of the account home)."
  type        = string
}

variable "item_images_bucket_name" {
  description = "Name of the R2 bucket that stores user-uploaded item images."
  type        = string
  default     = "organizing-app-item-images"
}

variable "r2_location" {
  description = "Optional location hint for the bucket (e.g. APAC, WNAM, ENAM, WEUR, EEUR, OC). Leave null to let Cloudflare choose."
  type        = string
  default     = null
}
