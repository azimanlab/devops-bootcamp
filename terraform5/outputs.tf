output "rackula_url" {
  description = "Rackula web UI (allow a minute for EC2 user-data to finish)."
  value       = "http://${module.my_server.public_ip}:8080"
}

output "server_id" {
  description = "EC2 instance ID."
  value       = module.my_server.id
}

output "ssm_command" {
  description = "Open a shell on the instance through AWS Systems Manager."
  value       = "aws ssm start-session --target ${module.my_server.id}"
}

output "rackula_url_2" {
  description = "Rackula web UI on the second instance (allow a minute for EC2 user-data to finish)."
  value       = "http://${module.my_server_2.public_ip}:8080"
}

output "server_id_2" {
  description = "EC2 instance ID of the second instance."
  value       = module.my_server_2.id
}

output "ssm_command_2" {
  description = "Open a shell on the second instance through AWS Systems Manager."
  value       = "aws ssm start-session --target ${module.my_server_2.id}"
}

output "rackula_url_private" {
  description = "Rackula on the private instance; reachable from inside the VPC, or use ssm_port_forward_private locally."
  value       = "http://${module.my_server_private.private_ip}:8080"
}

output "server_id_private" {
  description = "EC2 instance ID of the private instance."
  value       = module.my_server_private.id
}

output "ssm_command_private" {
  description = "Open a shell on the private instance through AWS Systems Manager."
  value       = "aws ssm start-session --target ${module.my_server_private.id}"
}

output "ssm_port_forward_private" {
  description = "Forward local port 8080 to the private instance, then open http://localhost:8080."
  value       = "aws ssm start-session --target ${module.my_server_private.id} --document-name AWS-StartPortForwardingSession --parameters '{\"portNumber\":[\"8080\"],\"localPortNumber\":[\"8080\"]}'"
}
