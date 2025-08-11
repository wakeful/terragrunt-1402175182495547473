# remote_state {
#   backend = "gcs"
#   generate = {
#     path      = "backend.tf"
#     if_exists = "overwrite_terragrunt"
#   }
#   config = {
#     bucket = "infra-terraform-state"
#     prefix = "${path_relative_to_include()}"
#     project = "admin"
#   }
# }

generate "provider" {
  path      = "backend.tf"
  if_exists = "overwrite"
  contents = <<EOF
terraform {
  backend "local" {
    path = "${get_repo_root()}/stat/${path_relative_to_include()}/terraform.tfstate"
  }
}
EOF
}