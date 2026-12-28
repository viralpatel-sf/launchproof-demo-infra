# LaunchProof demo infrastructure

One private S3 bucket, tagged for an invented deal. The workflows use the [LaunchProof](https://github.com/viralpatel-sf/launchproof) tool.

| File | What it is |
|---|---|
| `infra/main.tf` | The S3 bucket and the deal tag |
| `.launchproof.toml` | Links this project to its deal |
| `.github/workflows/` | Pull request check, deploy, approval and overview |

Setup steps are in `docs/DEMO.md` of the tool repository.
