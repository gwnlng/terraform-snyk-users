# Snyk User Terraform – uses the snykuser provider (local build from ../snykuser-tf-provider).
# To use the local provider, set TF_CLI_CONFIG_FILE or ~/.terraformrc with dev_overrides; see README.

provider "snykuser" {
  api_token = var.snyk_api_token
  base_url  = var.snyk_base_url != "" ? var.snyk_base_url : null
}
