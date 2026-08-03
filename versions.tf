terraform {
  required_version = ">= 1.5"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }
  }
}

# Auth comes from the CLOUDFLARE_API_TOKEN environment variable, so the
# token never lands in *.tf files or terraform.tfvars.
provider "cloudflare" {}
