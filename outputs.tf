output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "kubernetes_cluster_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

output "client_certificate" {
  value     = azurerm_kubernetes_cluster.aks.kube_config[0].client_certificate
  sensitive = true
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive = true
}

output "jenkins_server_ip" {
  value = azurerm_public_ip.jenkins_pip.ip_address
  description = "Public IP of the Jenkins Server"
}

output "tools_server_ip" {
  value = azurerm_public_ip.tools_pip.ip_address
  description = "Public IP of the Tools Server (SonarQube/Nexus)"
}
