output "vm_ip" {
  value = "Application is accessible at http://${aws_instance.vm.public_ip}"
}