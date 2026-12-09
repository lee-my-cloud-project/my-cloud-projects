output "my_organization" {
  type        = string
  value       = data.tfe_organization.my_organization.name
  description = "사용중인 조직의 이름"
}

output "my_workspace" {
  type        = string
  value       = data.tfe_workspace.bootstrap.name
  description = "사용중인 Workspace 이름"
}

output "execution_mode" {
  type        = string
  value       = data.tfe_workspace.bootstrap.execution_mode
  description = "이 Workspace의 실행 모드"
}