output "Public_Ip" {
  value = aws_instance.test_instance.public_ip
}