# Demo infrastructure

One private S3 bucket, managed with Terraform.

| When | Workflow | What runs |
|---|---|---|
| Every pull request | `plan.yml` | Terraform plan and the LaunchProof tag check |
| Merge to `main` that changes `infra/` | `apply.yml` | Terraform apply, live tag check, launch approval request |
| PR comment `/launchproof ...` | `approve.yml` | Approve, reject or record the revenue share |
| PR comment `/launchproof override CODE reason` | `override.yml` | Let a failed check pass, with the reason recorded |
| Every day, or run by hand | `launchproof-watch.yml` | Report deal stage changes and missing revenue shares |
| After each PR check | `record.yml` | Add the result to the deal's history |
| Run by hand | `setup.yml` | Create the revenue ID for a deal that has none |
| Run by hand | `history.yml` | Show who did what on a deal, and when |
| Weekdays, or run by hand | `report.yml` | Tell the partner's deals overview about this repository |

The tool is [`viralpatel-sf/launchproof-test/action`](https://github.com/viralpatel-sf/launchproof-test/blob/main/action/README.md), pinned to a commit. `.launchproof.toml` links this project to its deal.

## Repository variables

- `LAUNCHPROOF_PLAN_ROLE_ARN`
- `LAUNCHPROOF_DEPLOY_ROLE_ARN`
- `LAUNCHPROOF_TF_STATE_BUCKET`
- `LAUNCHPROOF_PARTNER_ROLE_ARN`
- `LAUNCHPROOF_STATE_BUCKET`

Optional: `LAUNCHPROOF_READ_ROLE_ARN` (deal details in the check), `LAUNCHPROOF_EXPLAIN_MODEL` (AI explanation) and `LAUNCHPROOF_APPROVERS` (who may approve or override).

## Try it

Open a pull request that removes the `aws-apn-id` tag from `infra/main.tf`. The LaunchProof check should turn red. Don't merge it.

## Blocking the merge

LaunchProof turns the check red when the tag is missing. Whether GitHub then stops the merge depends on the repository and your GitHub plan.

| Repository and plan | Can a red check block the merge? |
|---|:-:|
| Private repository, GitHub Free | ❌ |
| Public repository, GitHub Free | ✅ |
| Private repository, GitHub Pro or Team | ✅ |

**Private repository on GitHub Free:** the check fails and the comment says the merge is blocked, but **you can still merge the pull request**. GitHub doesn't enforce branch rules here, so don't merge a red pull request.

**Private repository on GitHub Pro or Team:** add this rule, and a pull request can't be merged until the check passes.

1. Open **Settings → Rules → Rulesets → New ruleset → New branch ruleset**.
2. Set **Enforcement status** to **Active**, and leave the **Bypass list** empty.
3. Under **Target branches**, choose **Add target → Include default branch**.
4. Turn on **Require a pull request before merging**.
5. Turn on **Require status checks to pass**, and add `LaunchProof`.
6. Click **Create**.

If `LaunchProof` isn't listed, open a pull request first so the check runs once.
