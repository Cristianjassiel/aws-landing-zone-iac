output "policy_gha_plan_state" {
  value       = module.iam_baseline.policy_gha_plan_state
  description = "JSON policy that lets gha-plan read the state and manage its lock."
}