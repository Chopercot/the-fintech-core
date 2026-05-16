output "k8s_node_public_ip" {
  description = "Public IP address of the K8s node"
  value       = yandex_compute_instance.k8s_node.network_interface[0].nat_ip_address
}
