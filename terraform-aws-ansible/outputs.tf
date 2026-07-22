output "instance_id" {
  value = aws_instance.ansible_controller.id
}

output "public_ip" {
  value = aws_instance.ansible_controller.public_ip
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.ansible_controller.public_ip}"
}
