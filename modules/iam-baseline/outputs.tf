output "policy_gha_plan_state" {
  value       = data.aws_iam_policy_document.policy_gha_plan_state.json
  description = "JSON policy that lets gha-plan read the state and manage its lock."
}

