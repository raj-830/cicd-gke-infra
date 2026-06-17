variable "cluster_name" {
 type = string
 #default = ""
}

variable "cluster_project_id" {
 type = string
 #default = ""
}


variable "cluster_location" {
 type = string
 default = "us-central1"
}


variable "cluster_network" {
 type = string
 default = "default"
}


variable "cluster_subnetwork" {
 type = string
 default = "default"
}


variable "cluster_node_count" {
 type = number
 default = 1
}

variable "cluster_master_auth_cidr" {
 type = string
 default = "192.168.1.0/24"
}


variable "cluster_master_cidr" {
 type = string
 default = "172.16.0.16/28"
}

variable "node_name" {
 type = string
 default = "gke-pool"
}


variable "node_disk_size" {
 type = number
 default = 100
}

variable "node_service_account" {
 type = string
 default = "infra-manager-sa@saas-demo-496915.iam.gserviceaccount.com"
}
