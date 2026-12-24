# repo-example-workspaces

Sample repo proving the **shipmate** GitHub Actions generalize to the
**workspace-per-environment** IaC layout: one directory per component, with
environments modeled as OpenTofu
[workspaces](https://opentofu.org/docs/cli/config/environment-variables/#tf_workspace)
rather than separate stacks or folders. Null resources only, local backend,
**zero cloud credentials**.

The engine and its workflows (plan, apply, unlock, post-merge and drift)
are identical to the other local-backend sample repos — only the
env-injection mechanism differs. That's the point: the same actions drive all
three layouts.

The engine's reusable workflows are referenced at `@main`: every run here
(plan, apply, unlock, post-merge and drift) executes the engine's
current default branch, so this sample has no engine pin to bump. Expect
`shipmate doctor` to annotate every run with one WARNING per `uses:` line
saying the ref is a branch, and a plan comment on every pull request because
of it. The warning is for consumers holding deploy credentials; this sample
has no cloud credentials. `repo-example-stacks-aws` is the release-pinned
sample.

## Environment selection: `TF_WORKSPACE`

The environment is chosen by the **`TF_WORKSPACE`** environment variable, which
the engine sets to the environment's name (`dev-eu`, `dev-us`). OpenTofu reads it, auto-selects the
named workspace, and auto-creates it on first use — so the engine's commands
need no `tofu workspace select` step and stay byte-identical to the other
flavors. State lives under `terraform.tfstate.d/<workspace>/`.

This is the idiomatic OpenTofu mechanism for workspace-per-env in CI.
`TF_WORKSPACE` (when set) is folded into shipmate's apply-match fingerprint, so
one environment's reviewed plan can never be applied against another's.

## Toolchain

- Terramate 0.17.1
- OpenTofu 1.13.1

## Layout

```
components/
  root.tm.hcl        # codegen (empty local backend, providers, main)
  app/               # one component stack (tagged env/dev-eu, env/dev-us)
terramate.tm.hcl     # project root marker
```

Env membership is carried by Terramate **tags** (`env/dev-eu`, `env/dev-us`) —
the same slash-form convention as the other sample repos.

## Fresh-clone walkthrough

```bash
terramate generate                       # codegen into components/app
terramate list --tags env/dev-eu         # -> components/app

export TF_WORKSPACE=dev-eu               # pick the environment
cd components/app
tofu init -input=false
tofu plan -input=false -lock=false       # workspace dev-eu auto-created; random_pet to add
tofu workspace show                      # -> dev-eu
```

Switch environments by changing `TF_WORKSPACE` (e.g. `dev-us`) — no code or
workflow change, matching shipmate's dynamic-env model.

> **Windows (PowerShell):** `$env:TF_WORKSPACE = "dev-eu"` instead of `export`.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
