output "node1_ip" { value = module.node1.public_ip }
output "node2_ip" { value = module.node2.public_ip }
output "node3_ip" { value = module.node3.public_ip }

#prometheus amali1
output "node1_private_ip" { value = module.node1.private_ip }
output "node2_private_ip" { value = module.node2.private_ip }
output "node3_private_ip" { value = module.node3.private_ip }