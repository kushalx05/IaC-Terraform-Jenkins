output "jenkins_public_ip" {
  description = "Public IP of the Jenkins instance"
  value       = aws_instance.jenkins.public_ip
}

output "jenkins_url" {
  description = "Jenkins URL (HTTP)"
  value       = "http://${aws_instance.jenkins.public_ip}:${var.jenkins_port}"
}
