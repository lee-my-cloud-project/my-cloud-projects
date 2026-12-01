variable "my_organization_name" {
  type        = string
  description = "Workspace가 위치할 조직의 이름"
}

variable "my_project_id" {
  type        = string
  description = "TFC Workspace를 배치할 Project의 이름"
}

variable "blue_environment" {
  type        = string
  description = "TFC Workspace의 이름"
}

variable "green_environment" {
  type        = string
  description = "TFC Workspace의 이름"
}