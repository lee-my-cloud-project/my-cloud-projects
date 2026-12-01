terraform {
  # 조직 지정  
  cloud {
    organization = "Lee-personal-project"

    # TFC Workspace 생성
    workspaces {
      name    = "2026NovProject-bluegreendeploy-bootstrap"
      project = "Cloud Projects"
    }
  }
}

# 생성된 Workspace에 대한 정보 추출
data "tfe_workspace" "bootstrap" {
  name         = "2026NovProject-bluegreendeploy-bootstrap"
  organization = var.my_organization_name
}

# Workspace가 가져야 할 권한을 부여
resource "tfe_variable" "workspace_tfe_token" {
  ## 필수사항. 변수의 특성과 이름
  category = "env"
  key      = "TFE_TOKEN"

  ## 변수 속성
  #지정된 Workspace에 저장
  workspace_id = data.tfe_workspace.bootstrap.id
  # 보안 토큰이므로 민감처리
  sensitive = true

  # 보안토큰값
  value_wo = var.tfe_token
}