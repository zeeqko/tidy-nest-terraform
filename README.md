# Infra

Terraform for the organizing app's cloud infrastructure (Cloudflare).

## Current resources

- `cloudflare_r2_bucket.item_images` — R2 bucket for user-uploaded item photos.

## Usage

```sh
export CLOUDFLARE_API_TOKEN="<your R2 read/edit token>"
cp terraform.tfvars.example terraform.tfvars   # then fill in the account ID
terraform init
terraform plan
terraform apply
```

The API token needs the **Workers R2 Storage: Edit** account permission.

Note: Terraform manages the bucket itself. For the backend to read/write
objects, create R2 access keys (Access Key ID / Secret) in the Cloudflare
dashboard under R2 → Manage API Tokens, and point the backend's S3 client at
the endpoint from `terraform output item_images_bucket_endpoint`.

The backend reads those keys from `R2_ACCOUNT_ID`, `R2_BUCKET`,
`R2_ACCESS_KEY_ID` and `R2_SECRET_ACCESS_KEY` (see `backend/.env.example`).
`docs/image-storage-r2.md` walks through how a photo travels from the client
into this bucket and back.
