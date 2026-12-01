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

## Ephemeral 또는 해당 속성이 부여된 변수

variable "tfe_token" {
  type        = string
  ephemeral   = true
  nullable    = false
  description = "Workspace에 부여하는 보안토큰값"
  # 아무것도 입력 되지 않을시 공란
  default = ""
}