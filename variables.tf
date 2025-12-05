variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
  default     = "hr-app-rg"
}

variable "location" {
  description = "Azure Region"
  type        = string
  default     = "Central India"
}

variable "cluster_name" {
  description = "Name of the AKS Cluster"
  type        = string
  default     = "hr-aks-cluster"
}

variable "dns_prefix" {
  description = "DNS Prefix for the cluster"
  type        = string
  default     = "hr-app-aks"
}

variable "node_count" {
  description = "Initial node count for the default pool"
  type        = number
  default     = 1 # Reduced to 1 to fit within quota limits
}

variable "vm_size" {
  description = "VM Size for the AKS nodes"
  type        = string
  default     = "Standard_B2s" # Burstable, 2 vCPU, 4GB RAM - widely available
}

variable "cicd_vm_size" {
  description = "VM Size for the CI/CD Server (Needs RAM for Sonar/Nexus)"
  type        = string
  default     = "Standard_B2s" # Burstable, 2 vCPU, 4GB RAM - widely available
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH Public Key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
