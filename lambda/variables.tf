variable "repository_name" {
  description = "Name for the public ECR repository."
  type        = string
}

variable "image_tag" {
  description = "Tag to apply to the built image."
  type        = string
}

variable "platform" {
  description = "Target platform for the build."
  type        = string
  default     = "linux/amd64"
}

variable "catalog_description" {
  description = "Short description shown in the ECR Public gallery."
  type        = string
  default     = "Scheduled Lambda image published from the lambdacron template."
}

variable "catalog_about_text" {
  description = "About text shown in the ECR Public gallery."
  type        = string
  default     = "Public image for a scheduled Lambda job built from the lambdacron template repository."
}

variable "catalog_usage_text" {
  description = "Usage text shown in the ECR Public gallery."
  type        = string
  default     = "Publish this image separately, then configure a downstream deployment repository to consume the public repository URL and tag."
}

variable "build_context_paths" {
  description = "Optional list of paths to hash for detecting build context changes."
  type        = list(string)
  default     = null
}

variable "build_context_patterns" {
  description = "Glob patterns to include when hashing build context for rebuilds."
  type        = list(string)
  default = [
    "Dockerfile",
    "requirements.txt",
    "lambda_handler.py",
  ]
}

variable "catalog_architectures" {
  description = "Supported CPU architectures for the public catalog."
  type        = list(string)
  default     = ["x86-64"]
}

variable "catalog_operating_systems" {
  description = "Supported operating systems for the public catalog."
  type        = list(string)
  default     = ["Linux"]
}

variable "tags" {
  description = "Tags to apply to created resources."
  type        = map(string)
  default     = {}
}
