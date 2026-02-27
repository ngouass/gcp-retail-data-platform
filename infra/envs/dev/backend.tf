terraform {
  backend "gcs" {
    bucket = "retail-dpf-terraform-state-dev"
    prefix = "infra"
  }
}
