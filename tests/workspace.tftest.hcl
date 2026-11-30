mock_provider "github" {}
mock_provider "google" {}

variables {
  name                 = "cloudwalksolutions-dev"
  org_name             = "acme"
  allow_tf_workspaces  = true
  workspace_project_id = "acme-admin-project"
}

run "names_the_workload_identity_pool_within_googles_limit" {
  command = plan

  assert {
    condition     = length(google_iam_workload_identity_pool.github_pool[0].display_name) <= 32
    error_message = "Google refuses a workload identity pool display name longer than 32 characters"
  }
}
