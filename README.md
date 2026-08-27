# infra-modules

Reusable Terraform modules with a GitHub Actions pipeline: `terraform plan` on every
pull request, `apply` on merge to `main`. Modules are validated locally against
[LocalStack](https://localstack.cloud/) so the full workflow runs without a paid cloud account.

## Modules

| Module | Purpose | Status |
|---|---|---|
| [`network`](modules/network/) | VPC, subnets, routing, security groups | in progress |
| [`k8s-cluster`](modules/k8s-cluster/) | k3s cluster on existing VMs (cloud-init + provisioning) | planned |
| [`database`](modules/database/) | PostgreSQL/MariaDB instance with backups | planned |
| [`cloudflare-dns`](modules/cloudflare-dns/) | DNS records + proxied entries on Cloudflare | planned |

## Workflow

```
PR opened  ──▶  fmt check + validate + tflint + plan (posted as PR comment)
merge main ──▶  apply (environment-gated)
```

## Local development

```bash
# start LocalStack (docker)
docker run -d --name localstack -p 4566:4566 localstack/localstack

cd examples/localstack
terraform init
terraform plan
```

## Design notes

- Every module pins provider versions and exposes a minimal, typed variable surface.
- No secrets in state or code: credentials come from environment / OIDC only.
- `examples/` doubles as integration tests — if the example doesn't apply, CI fails.
