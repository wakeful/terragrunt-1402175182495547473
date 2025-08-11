include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

# include "provider" {
#   path   = find_in_parent_folders("provider.hcl")
#   expose = true
# }

terraform {
  source = "${get_repo_root()}/module/message"
  # source = "../../..//modules/gcp/gke/autopilot?ref=${values.version}"
}

# dependency "network" {
#   config_path = values.network_path
#
#   mock_outputs = {
#     self = "https://www.googleapis.com/compute/v1/projects/project/global/networks/network"
#     name = "network"
#   }
# }

inputs = {
  msg = try(values.msg, "defaul echo from unit")
  # name               = values.name
  # network            = dependency.network.outputs.name
  # control_plane_cidr = values.control_plane_cidr
  # nodes_cidr         = values.nodes_cidr
  # services_cidr      = values.services_cidr
  # pods_cidr          = values.pods_cidr
}