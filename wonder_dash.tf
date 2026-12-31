locals {
  wonder_dash_team = [
    "cnpcshangbo",
  ]
  wonder_dash_repositories = [
    "wonder_dash-release",
  ]
}

module "wonder_dash_team" {
  source       = "./modules/release_team"
  team_name    = "wonder_dash"
  members      = local.wonder_dash_team
  repositories = local.wonder_dash_repositories
  depends_on   = [github_membership.members, github_repository.repositories]
}
