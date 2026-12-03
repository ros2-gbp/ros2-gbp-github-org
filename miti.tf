locals {
  miti_team = [
    "hiran-t",
  ]
  miti_repositories = [
    "miti_sdk-release",
  ]
}

module "miti_team" {
  source       = "./modules/release_team"
  team_name    = "miti"
  members      = local.miti_team
  repositories = local.miti_repositories
  depends_on   = [github_membership.members, github_repository.repositories]
}
