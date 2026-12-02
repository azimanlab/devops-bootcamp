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
