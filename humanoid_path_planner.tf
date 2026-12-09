locals {
  humanoid_path_planner_team = [
    "florent-lamiraux",
    "nim65s",
    "olivier-stasse",
  ]
  humanoid_path_planner_repositories = [
    "hpp-affordance-release",
    "hpp-baxter-release",
    "hpp-bezier-com-traj-release",
    "hpp-centroidal-dynamics-release",
    "hpp-constraints-release",
    "hpp-core-release",
    "hpp-environments-release",
    "hpp-exec-release",
    "hpp-gepetto-viewer-release",
    "hpp-manipulation-release",
    "hpp-manipulation-urdf-release",
    "hpp-pinocchio-release",
    "hpp-plot-release",
    "hpp-python-release",
    "hpp-romeo-release",
    "hpp-rviz-release",
    "hpp-statistics-release",
    "hpp-tools-release",
    "hpp-toppra-release",
    "hpp-tutorial-release",
    "hpp-universal-robot-release",
    "hpp-util-release",
  ]
}

module "humanoid_path_planner_team" {
  source       = "./modules/release_team"
  team_name    = "humanoid_path_planner"
  members      = local.humanoid_path_planner_team
  repositories = local.humanoid_path_planner_repositories
  depends_on   = [github_membership.members, github_repository.repositories]
}
