terraform {
  required_version = ">= 1.0"
  required_providers {
    snykuser = {
      source  = "registry.terraform.io/snyk/snykuser"
      version = "0.1.0"
    }
  }
}
