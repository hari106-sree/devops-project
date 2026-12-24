resource "aws_ecr_repository" "app" {
  name         = "devops-app"
  force_delete = true
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}
