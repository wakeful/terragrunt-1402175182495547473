unit "network" {
  source = "${get_repo_root()}/unit/mock"
  # source = "../../../catalog//units/gcp/network?ref=v1.0.0"
  path = "network"
  values = {
    msg = "hello from network"
    # version = "v1.0.0"
    #
    # name = "admin-main"
  }
}

unit "gke_main" {
  source = "${get_repo_root()}/unit/mock"
  # source = "../../../catalog//units/gcp/gke/autopilot?ref=v1.0.0"
  path = "gke/admin-main/cluster"
  values = {
    msg = "hello from gke-main"
    # version = "v1.0.0"
    #
    # network_path = "../../../network"
    #
    # name               = "admin-main"
    # control_plane_cidr = "10.50.0.0/28"
    # nodes_cidr         = "10.50.1.0/24"
    # services_cidr      = "10.50.2.0/23"
    # pods_cidr          = "10.50.8.0/21"
  }
}