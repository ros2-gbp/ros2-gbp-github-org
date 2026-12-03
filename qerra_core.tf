locals {
  qerra_core_team = [
    "marunigno-ship-it",
  ]
  qerra_core_repositories = [
    "qerra_core-release",
  ]
}

module "qerra_core_team" {
  source       = "./modules/release_team"
  team_name    = "qerra_core"
  members      = local.qerra_core_team
  repositories = local.qerra_core_repositories
  depends_on   = [github_membership.members, github_repository.repositories]
}
