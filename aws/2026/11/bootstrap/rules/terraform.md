# Terraform 네이밍 컨벤션 가이드

이 문서는 일관성 있고 가독성 높은 Terraform 코드 작성을 위한 블록 및 리소스 이름 명명 규칙을 정의합니다. 본 가이드는 **HashiCorp의 Terraform 공식 네이밍 규칙**을 기반으로 하며, 팀 내 가독성을 높이기 위한 커스텀 규칙을 포함합니다.

---

## 1. 기본 원칙 (Terraform 공식 규칙)

Terraform의 모든 식별자(리소스, 데이터 소스, 변수, 출력 등)는 아래의 기본 규칙을 따릅니다.

* **표기법 (Case):** 하이픈(`-`) 대신 **언더스코어(`_`)**를 사용하는 `snake_case`를 사용합니다.
* **문자 제한:** 영문 소문자(`a-z`), 숫자(`0-9`), 언더스코어(`_`)만 사용합니다. (첫 글자는 반드시 영문 소문자로 시작)
* **단수형 사용:** 단일 객체를 나타내는 리소스나 변수는 복수형 대신 **단수형(Singular)**을 사용합니다.
  * ✅ `aws_instance.web`
  * ❌ `aws_instance.webs`
* **명확하고 설명적인 이름:** 축약어 사용을 지양하고, 해당 블록의 역할이나 목적을 명확히 알 수 있는 이름을 사용합니다.

---

## 2. 리소스(Resource) 및 데이터 소스(Data Source) 규칙

### 💡 핵심 규칙: 리소스 타입에서 이름 가져오지 않기
리소스의 로컬 이름(Local Name)을 지을 때, **리소스 타입(`aws_instance`, `aws_s3_bucket` 등)에 포함된 단어를 반복해서 사용하지 않습니다.** 리소스 타입 자체가 이미 무엇을 만드는지 설명하고 있으므로, 이름에는 **'역할'이나 '용도'**만 명시합니다.

#### 예시 1: EC2 인스턴스 (`aws_instance`)
```hcl
# ✅ Good: 인스턴스의 역할(web, testdb)만 명시
resource "aws_instance" "web" {
  # ...
}

resource "aws_instance" "testdb" {
  # ...
}

# ❌ Bad: 리소스 타입의 'instance'를 중복으로 사용함
resource "aws_instance" "instance1" {
  # ...
}

resource "aws_instance" "web_instance" {
  # ...
}
```

#### 예시 2: S3 버킷 (`aws_s3_bucket`)
```hcl
# ✅ Good: 버킷의 용도만 명시
resource "aws_s3_bucket" "access_logs" {
  # ...
}

# ❌ Bad: 'bucket'이나 's3'를 중복으로 사용함
resource "aws_s3_bucket" "access_logs_bucket" {
  # ...
}
```

### 단일 리소스 명명 (`main` 또는 `this`)
모듈이나 특정 구성 내에서 해당 타입의 리소스가 단 하나만 존재하고, 별도의 구분이 필요 없는 경우 Terraform 공식 권장 이름인 **`main`** 또는 **`this`**를 사용합니다.

```hcl
# ✅ Good: 단일 VPC를 구성할 때
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}
```

---

## 3. 변수(Variable) 및 출력(Output) 규칙

### 입력 변수 (`variable`)
* 이름만 보고도 어떤 값을 입력해야 하는지, 어떤 리소스와 연관되는지 유추할 수 있어야 합니다.
* `description`과 `type`을 항상 명시하는 것을 권장합니다.
* 불리언(Boolean) 타입의 변수는 긍정형으로 작성합니다. (`disable_...` 대신 `enable_...` 사용)

```hcl
# ✅ Good
variable "vpc_cidr_block" {
  description = "VPC에 할당할 CIDR 블록"
  type        = string
}

variable "enable_nat_gateway" {
  description = "NAT Gateway 활성화 여부"
  type        = bool
  default     = true
}

# ❌ Bad
variable "cidr" { ... }         # 무엇의 CIDR인지 불명확함
variable "disable_nat" { ... }  # 부정형 변수명은 혼동을 유발함
```

### 출력 값 (`output`)
* 출력 값은 `{이름}_{타입}_{속성}` 형태를 기본으로 하되, 리소스 이름과 속성이 명확하다면 `{리소스_역할}_{속성}` 형태로 간결하게 작성합니다.
* `description`을 반드시 포함합니다.

```hcl
# ✅ Good
output "web_public_ip" {
  description = "웹 서버 인스턴스의 퍼블릭 IP 주소"
  value       = aws_instance.web.public_ip
}

output "access_logs_bucket_arn" {
  description = "액세스 로그용 S3 버킷의 ARN"
  value       = aws_s3_bucket.access_logs.arn
}
```

---

## 4. 요약 체크리스트

코드를 작성한 후 아래 항목을 확인하세요.

- [ ] 모든 블록 이름에 대문자나 하이픈(`-`) 없이 `snake_case`만 사용했는가?
- [ ] 리소스 이름에 리소스 타입(예: `instance`, `vpc`, `bucket`, `sg` 등)이 중복으로 들어가지 않았는가?
- [ ] 복수형 대신 단수형을 사용했는가?
- [ ] 단일 리소스인 경우 `main` 또는 `this`를 사용했는가?
- [ ] 모든 `variable`과 `output`에 `description`이 작성되었는가?