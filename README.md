# LaunchProof demo infrastructure

One private S3 bucket, tagged for an invented deal. The workflows use the [LaunchProof](https://github.com/viralpatel-sf/launchproof-test) tool.

| File | What it is |
|---|---|
| `infra/main.tf` | The S3 bucket and the deal tag |
| `.launchproof.toml` | Links this project to its deal |
| `.github/workflows/` | Setup, pull request check, override, deploy, approval, record, history and overview |

Setup steps are in [`action/README.md`](https://github.com/viralpatel-sf/launchproof-test/blob/main/action/README.md) of the tool repository.
