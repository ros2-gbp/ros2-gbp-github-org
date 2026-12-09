locals {
  igo_nav2_controller_team = [
    "Doribelove",
  ]
  igo_nav2_controller_repositories = [
    "igo_nav2_controller-release",
  ]
}

module "igo_nav2_controller_team" {
  source       = "./modules/release_team"
  team_name    = "igo_nav2_controller"
  members      = local.igo_nav2_controller_team
  repositories = local.igo_nav2_controller_repositories
  depends_on   = [github_membership.members, github_repository.repositories]
}
