# 작업 초기 설정

## 설명
이곳에서 필요한 모든 기초 설정을 진행 합니다.

Github Action 에서 Terraform Cloud Workspace를 생성하고 이 Workspace에서 새로운 Workspace 생성 및 기초적인 AWS IAM OIDC Web Identity를 생성 합니다.

## 사용 조건
아래 조건들을 모두 만족해야 합니다.
- Github Action을 쓸 수 있도록 저장소를 이미 설정되어 있음
- Terraform Cloud에서 이미 Organization이 만들어짐
- 개발자 PC에서 적절한 권한을 가진 IAM 사용자로 로그인 된 상태

## 사용 방법
'backend.tf'를 먼저 초기화 설정을 해야 합니다.
나머지 리소스 생성과 관련된 것들은 지난 커밋을 참고하거나 블로그 글을 참고하세요.

## 필수 파일 설명

'rules/': AI Agent가 읽고 이해할 수 있는 규칙들을 담았습니다. 사람과 AI 모두 이해하도록 만든 규칙들이 있으니 새로운 업데이트를 진행하면 이 안의 문서들을 업데이트 하세요. 테스트 중인 규칙의 경우 내부에 'dev/', 'staging/'과 같은 디랙토리를 만든 뒤에 테스트 하세요.

'backend.tf': 가장 먼저 설정해야 하는 Terraform Backend가 지정되어 있습니다.

'variables.tf': Terraform 변수가 정의 됩니다.

'outputs.tf': Terraform 내에서 생성된 Block 중에서 내가 알아보고 싶은 Block의 결과값을 출력하는데 사용합니다.

## 작업 완료 조건
Blue/Green 환경에 사용할 Workspace가 있어야 합니다.

Workspace는 지정된 저장소의 Branch에서 새로운 커밋이 있을 때 마다 VSC에서 해당 브랜치의 커밋을 받고 인프라를 업데이트 할 수 있어야 합니다.

각 Workspace는 AWS IAM OIDC Role을 사용해 각 환경을 업데이트 합니다.