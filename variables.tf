variable "aws_region" {
  description = "AWS region for private ECR, Lambda, SNS, and SQS resources."
  type        = string
}

variable "schedule_expression" {
  description = "EventBridge schedule expression for the EC2 uptime scan."
  type        = string
}

variable "topic_name" {
  description = "SNS topic name for scheduled enforcement results."
  type        = string
}

variable "fifo_topic" {
  description = "Whether to create the SNS topic as FIFO."
  type        = bool
  default     = true
}

variable "content_based_deduplication" {
  description = "Whether FIFO SNS content-based deduplication is enabled."
  type        = bool
  default     = true
}

variable "max_uptime_tag_key" {
  description = "Tag key whose value defines the maximum allowed uptime in hours for an EC2 instance."
  type        = string
  default     = "max_hours_uptime"

  validation {
    condition     = length(trimspace(var.max_uptime_tag_key)) > 0
    error_message = "max_uptime_tag_key must be non-empty."
  }
}

variable "enforcement_action" {
  description = "Action to take for overdue instances. Supported values are notify, stop, and terminate."
  type        = string
  default     = "terminate"

  validation {
    condition     = contains(["notify", "stop", "terminate"], var.enforcement_action)
    error_message = "enforcement_action must be one of notify, stop, or terminate."
  }
}

variable "lambda_env" {
  description = "Additional environment variables to merge into the scheduled Lambda. Project-specific settings override conflicting keys."
  type        = map(string)
  default     = {}
}

variable "lambda_timeout" {
  description = "Scheduled Lambda timeout in seconds."
  type        = number
  default     = 300
}

variable "lambda_memory_size" {
  description = "Scheduled Lambda memory size in MB."
  type        = number
  default     = 256
}

variable "lambda_name" {
  description = "Optional name for the scheduled Lambda."
  type        = string
  default     = null
}

variable "lambda_image_command" {
  description = "Optional override for the scheduled Lambda image command."
  type        = list(string)
  default     = null
}

variable "create_test_url" {
  description = "Whether to create a Lambda Function URL for manual test invokes."
  type        = bool
  default     = false
}

variable "lambda_public_repo_url" {
  description = "Public ECR repository URL for the scheduled Lambda image."
  type        = string
  default     = "public.ecr.aws/i9p4w7k9/ec2-zombie-killer-lambdacron"
}

variable "lambda_public_tag" {
  description = "Tag for the public scheduled Lambda image."
  type        = string
  default     = "latest"
}

variable "lambda_private_repository_name" {
  description = "Optional name for the private ECR repository that stores the republished scheduled Lambda image."
  type        = string
  default     = "ec2-zombie-killer"
}

variable "lambda_enable_kms_encryption" {
  description = "Enable KMS encryption on the private scheduled Lambda ECR repository."
  type        = bool
  default     = false
}

variable "lambda_kms_key_arn" {
  description = "KMS key ARN to use when lambda_enable_kms_encryption is true."
  type        = string
  default     = null
}

variable "notification_public_repo_url" {
  description = "Public ECR repository URL for the shared notification image."
  type        = string
  default     = "public.ecr.aws/i9p4w7k9/lambdacron-notifications"
}

variable "notification_public_tag" {
  description = "Tag for the shared notification image."
  type        = string
  default     = "latest"
}

variable "notification_image_uri_override" {
  description = "Optional full image URI for notification Lambdas. When set, notification image republish is skipped."
  type        = string
  default     = null

  validation {
    condition     = try(length(trimspace(var.notification_image_uri_override)) > 0, var.notification_image_uri_override == null)
    error_message = "notification_image_uri_override must be null or a non-empty image URI."
  }
}

variable "notification_private_repository_name" {
  description = "Optional name for the private ECR repository that stores the republished notification image."
  type        = string
  default     = "ec2-zombie-killer-notification"
}

variable "notification_enable_kms_encryption" {
  description = "Enable KMS encryption on the private notification ECR repository."
  type        = bool
  default     = false
}

variable "notification_kms_key_arn" {
  description = "KMS key ARN to use when notification_enable_kms_encryption is true."
  type        = string
  default     = null
}

variable "email_result_types" {
  description = "Result types to subscribe to for email notifications."
  type        = list(string)
  default = [
    "OVERDUE_INSTANCES",
    "STOP_REQUESTED",
    "TERMINATION_REQUESTED",
    "INSTANCE_ACTION_ERRORS",
    "INVALID_UPTIME_TAGS",
  ]
}

variable "email_fifo_queue_name" {
  description = "Name for the FIFO SQS queue feeding the email notifier. Must end with .fifo."
  type        = string
  default     = "ec2-zombie-killer-email.fifo"

  validation {
    condition     = endswith(var.email_fifo_queue_name, ".fifo")
    error_message = "email_fifo_queue_name must end with .fifo to be a valid FIFO SQS queue name."
  }
}

variable "email_subject_template_file" {
  description = "Optional path to the email subject template file."
  type        = string
  default     = ""
}

variable "email_text_template_file" {
  description = "Optional path to the email plaintext template file."
  type        = string
  default     = ""
}

variable "email_html_template_file" {
  description = "Optional path to the email HTML template file."
  type        = string
  default     = ""
}

variable "email_sender" {
  description = "Sender email address for SES. Required when email_recipients is non-empty."
  type        = string
  default     = ""
}

variable "email_recipients" {
  description = "Recipient email addresses for SES. Leave empty to skip email notification deployment."
  type        = list(string)
  default     = []
}

variable "email_reply_to" {
  description = "Optional reply-to email addresses for SES."
  type        = list(string)
  default     = []
}

variable "email_lambda_name" {
  description = "Optional name for the email notification Lambda."
  type        = string
  default     = null
}

variable "email_timeout" {
  description = "Email notifier Lambda timeout in seconds."
  type        = number
  default     = 30
}

variable "email_memory_size" {
  description = "Email notifier Lambda memory size in MB."
  type        = number
  default     = 256
}

variable "email_batch_size" {
  description = "Maximum number of records per email notifier Lambda invocation."
  type        = number
  default     = 10
}

variable "email_enabled" {
  description = "Enable the email notification event source mapping."
  type        = bool
  default     = true
}

variable "scheduled_lambda_additional_policy_arns" {
  description = "Additional pre-existing managed policy ARNs to attach to the scheduled Lambda role."
  type        = list(string)
  default     = []
}

variable "scheduled_lambda_additional_policy_json" {
  description = "Optional IAM policy JSON to attach to the scheduled Lambda role."
  type        = string
  default     = null

  validation {
    condition     = try(length(trimspace(var.scheduled_lambda_additional_policy_json)) > 0, var.scheduled_lambda_additional_policy_json == null)
    error_message = "scheduled_lambda_additional_policy_json must be null or a non-empty JSON string."
  }
}

variable "scheduled_lambda_additional_policy_name" {
  description = "Optional IAM policy name for scheduled_lambda_additional_policy_json."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to created resources."
  type        = map(string)
  default     = {}
}
