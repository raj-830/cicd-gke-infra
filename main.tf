
######################### main.tf #############
module "cicd-gke1" {
 source     = "github.com/SRT-ISV/terraform-google-gke//modules/gke-standard-cluster?ref=v1.1.1"
 name       = var.cluster_name 
 project_id = var.cluster_project_id 
 location   = var.cluster_location 
 network    = var.cluster_network
 subnetwork = var.cluster_subnetwork
 node_locations = [
   "us-central1-a",
   "us-central1-b",
   "us-central1-c",
 ]
 initial_node_count = var.cluster_node_count

 ip_allocation_policy = {
   stack_type = "IPV4"
 }
 master_authorized_networks_config = {
   cidr_blocks = [{
     cidr_block   = var.cluster_master_auth_cidr
     display_name = "range1"
   }]
   private_endpoint_enforcement_enabled = true
 }
 node_config = {
   shielded_instance_config = {
     enable_integrity_monitoring = true
     enable_secure_boot          = true
   }
 }
 
  control_plane_endpoints_config = {
    dns_endpoint_config = {
      allow_external_traffic = true
    }
  }
 

 private_cluster_config = {
   enable_private_endpoint = true
   enable_private_nodes    = true
   master_global_access_config = {
     enabled = true
   }
   master_ipv4_cidr_block = var.cluster_master_cidr
 }
 workload_identity_config = {
   workload_pool = "${var.cluster_project_id}.svc.id.goog"
 }
 private_ipv6_google_access = "PRIVATE_IPV6_GOOGLE_ACCESS_DISABLED"
 datapath_provider          = "LEGACY_DATAPATH"
}


module "gke-node-pool-1" {
 source     = "github.com/terraform-google-modules/terraform-google-kubernetes-engine//modules/gke-node-pool?ref=v44.0.0"
 cluster    = module.cicd-gke1.cluster_id
 project_id = var.cluster_project_id
 location   = var.cluster_location
 node_locations = [
   "us-central1-a",
   "us-central1-b",
   "us-central1-c",
 ]
 name = var.node_name
 node_config = {
   disk_size_gb = var.node_disk_size 
   disk_type    = "pd-standard"
   image_type   = "COS_CONTAINERD"
   kubelet_config = {
     insecure_kubelet_readonly_port_enabled = false
   }
   machine_type    = "e2-medium"
   service_account = var.node_service_account 
   shielded_instance_config = {
     enable_integrity_monitoring = true
     enable_secure_boot          = true
   }
   workload_metadata_config = {
     mode = "GKE_METADATA"
   }
 }
 network_config = {
   create_pod_range     = true
   enable_private_nodes = true
 }


}
