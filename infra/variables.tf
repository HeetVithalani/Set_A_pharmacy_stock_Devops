variable "app_name" {
  type        = string
  description = "Application name"
  default     = "pharmacy-stock-api"
}

variable "app_env" {
  type        = string
  description = "Deployment environment (dev, staging, prod)"
  default     = "dev"
}

variable "log_level" {
  type        = string
  description = "Application log level"
  default     = "INFO"
}

variable "port" {
  type        = number
  description = "Listening port for the HTTP server"
  default     = 8080

  validation {
    condition     = var.port >= 1024 && var.port <= 65535
    error_message = "Port must be an unprivileged port between 1024 and 65535."
  }
}

variable "fail_mode" {
  type        = number
  description = "Set to 1 to simulate readiness failure, 0 for normal operation"
  default     = 0

  validation {
    condition     = contains([0, 1], var.fail_mode)
    error_message = "fail_mode must be either 0 or 1."
  }
}