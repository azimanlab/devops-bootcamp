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
