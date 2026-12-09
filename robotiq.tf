locals {
  robotiq_team = [
    "ebarnett3",
    "mbegin-robotiq",
    "robotiq-bot",
    "robotiq-itops",
  ]
  robotiq_repositories = [
    "robotiq-ros-release",
  ]
}

module "robotiq_team" {
  source       = "./modules/release_team"
  team_name    = "robotiq"
  members      = local.robotiq_team
  repositories = local.robotiq_repositories
  depends_on   = [github_membership.members, github_repository.repositories]
}
