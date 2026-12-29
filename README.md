# Demo infrastructure

One private S3 bucket, managed with Terraform.

| When | Workflow | What runs |
|---|---|---|
| Every pull request | `plan.yml` | Terraform plan and the LaunchProof tag check |
| Merge to `main` that changes `infra/` | `apply.yml` | Terraform apply, live tag check, launch approval request |
| PR comment `/launchproof ...` | `approve.yml` | Approve, reject or record the revenue share |
| PR comment `/launchproof override CODE reason` | `override.yml` | Let a failed check pass, with the reason recorded |
| Every day, or run by hand | `watch.yml` | Report deal stage changes and missing revenue shares |
| After each PR check | `record.yml` | Add the result to the deal's history |
| Run by hand | `setup.yml` | Create the revenue ID for a deal that has none |
| Run by hand | `history.yml` | Show who did what on a deal, and when |
| Weekdays, or run by hand | `report.yml` | Tell the partner's deals overview about this repository |

The tool is [`viralpatel-sf/launchproof-test/action`](https://github.com/viralpatel-sf/launchproof-test/blob/main/action/README.md), pinned to one commit. `.launchproof.toml` links this project to its deal.

## Repository variables

- `LAUNCHPROOF_PLAN_ROLE_ARN`
- `LAUNCHPROOF_DEPLOY_ROLE_ARN`
- `LAUNCHPROOF_TF_STATE_BUCKET`
- `LAUNCHPROOF_PARTNER_ROLE_ARN`
- `LAUNCHPROOF_STATE_BUCKET`
