# Create Azure DevOps project
resource "azuredevops_project" "this" {
  name               = var.project_name
  description        = var.description
  visibility         = var.visibility
  version_control    = var.version_control
  work_item_template = var.work_item_template
}

# Optional: create a default repo
resource "azuredevops_git_repository" "default_repo" {
  count      = var.create_repo ? 1 : 0
  name       = var.repo_name
  project_id = azuredevops_project.this.id
  initialization {
    init_type = "Clean"
  }
}
