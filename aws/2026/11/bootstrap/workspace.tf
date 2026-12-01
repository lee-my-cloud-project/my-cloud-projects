# TFC 조직 지정
data "tfe_organization" "my_organization" {
  name = var.my_organization_name
}

## Workspace의 권한이 부여될 때 까지 사용 금지.
# Blue Deployment용 TFC Workspace 생성
# resource "tfe_workspace" "blue_environment" {
#   name         = var.blue_environment
#   project_id   = var.my_project_id
#   organization = data.tfe_organization.my_organization.name
# }

# # Green Deployment용 TFC Workspace 생성
# resource "tfe_workspace" "green_environment" {
#   name         = var.green_environment
#   project_id   = var.my_project_id
#   organization = data.tfe_organization.my_organization.name
# }
