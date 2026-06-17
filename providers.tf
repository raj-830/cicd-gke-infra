##################### provider.tf ############


terraform {
 required_version = ">= 1.3"
 required_providers {
   google = {
     source  = "hashicorp/google"
     version = ">= 7.17.0, < 8" #">= 4.64, < 8"
   }
   google-beta = {
     source  = "hashicorp/google-beta"
     version = ">= 7.17.0, < 8" #">= 4.64, < 8"
   }
   kubernetes = {
    source  = "hashicorp/kubernetes"
    version = ">= 2.10, < 4"
   }
   random = {
    source  = "hashicorp/random"
    version = ">= 2.1"
   }
 }
 }








provider "google" {}


provider "google-beta" {}

