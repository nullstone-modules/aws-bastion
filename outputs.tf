output "region" {
  value       = data.aws_region.this.region
  description = "string ||| The AWS region where the EC2 instance resides."
}

output "instance_id" {
  value       = aws_instance.this.id
  description = "string ||| The Instance ID of the EC2 instance."
}

output "adminer" {
  value = {
    role_arn         = aws_iam_role.adminer.arn
    session_duration = 3600
  }

  description = "object({ role_arn: string, session_duration: number }) ||| An IAM role with explicit privilege to admin the EC2 instance. Assumable by the Nullstone agent."
}

output "private_urls" {
  value       = local.private_urls
  description = "list(string) ||| A list of URLs only accessible inside the network"
}

output "public_urls" {
  value       = local.public_urls
  description = "list(string) ||| A list of URLs accessible to the public"
}

output "public_ip" {
  value = aws_instance.this.public_ip
}

output "ssh_user" {
  value = "ubuntu"
}
