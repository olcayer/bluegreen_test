variable "aws_region" {
  description = "USA region to deploy into (us-east-2 = Ohio)."
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Name prefix used for every resource."
  type        = string
  default     = "bluegreen"
}

variable "github_repo" {
  description = "owner/repo that is allowed to deploy via GitHub OIDC."
  type        = string
  default     = "euron-tech/bluegreen"
}

variable "github_repo_immutable" {
  description = <<-EOT
    GitHub's newer "immutable" form of the repository name, which some
    organisations now get in the OIDC token instead of owner/repo.
    Find yours with:
      gh api /repos/OWNER/REPO/actions/oidc/customization/sub
    and copy the part of sub_claim_prefix after "repo:".
    Leave as "" if your organisation still uses the classic form.
  EOT
  type        = string
  default     = "euron-tech@174736499/bluegreen@1314977983"
}

variable "container_port" {
  description = "Port the FastAPI container listens on."
  type        = number
  default     = 8000
}

variable "desired_count" {
  description = "How many Fargate tasks to run."
  type        = number
  default     = 2
}

variable "alert_email" {
  description = <<-EOT
    Where CloudWatch alarms are emailed. Leave "" to create the alarms without
    sending anything anywhere. If you do set it, AWS emails you a confirmation
    link once - click it, or you will never receive an alert.
  EOT
  type        = string
  default     = ""
}

variable "image_tag" {
  description = "ECR image tag used for the very first task definition."
  type        = string
  default     = "latest"
}
