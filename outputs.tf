output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_eip.vm_eip.public_ip
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.free_tier_vm.id
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.free_tier_vm.private_ip
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.allow_ssh.id
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i /path/to/your/key.pem ec2-user@${aws_eip.vm_eip.public_ip}"
}
