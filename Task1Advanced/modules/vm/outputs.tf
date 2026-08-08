output "vm_id" {
  description = "ID of the created VM"
  value       = aws_instance.vm.id
}

output "vm_name" {
  description = "Name of the created VM"
  value       = aws_instance.vm.tags.Name
}

output "vm_ip_address" {
  description = "Public IP address"
  value       = aws_instance.vm.public_ip
}

output "vm_private_ip" {
  description = "Private IP address"
  value       = aws_instance.vm.private_ip
}

output "vm_public_dns" {
  description = "Public DNS"
  value       = aws_instance.vm.public_dns
}

output "additional_disk_id" {
  description = "ID of additional disk (if created)"
  value       = var.additional_disk_size > 0 ? aws_ebs_volume.additional[0].id : null
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.vm.id
}

output "key_name" {
  description = "Name of the SSH key pair"
  value       = aws_key_pair.vm.key_name
}