variable "organization_url" {
  type        = string
  description = "Azure DevOps organization service URL (e.g. https://dev.azure.com/myorg)"
}

variable "pat" {
  type        = string
  sensitive   = true
  description = "Personal Access Token with project and repo permissions"
}

variable "project_name" {
  type        = string
  description = "Name of the Azure DevOps project to create"
}

variable "description" {
  type        = string
  default     = "Managed by Terraform"
  description = "Description of the project"
}

variable "visibility" {
  type        = string
  default     = "private"
  description = "Project visibility (private or public)"
}

variable "version_control" {
  type        = string
  default     = "Git"
  description = "Version control type (Git or TFVC)"
}

variable "work_item_template" {
  type        = string
  default     = "Agile"
  description = "Work item process template (Agile, Scrum, CMMI)"
}

variable "create_repo" {
  type        = bool
  default     = true
  description = "Whether to create a default Git repo"
}

variable "repo_name" {
  type        = string
  default     = "main"
  description = "Name of the default repository"
}
