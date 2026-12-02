# Developer tooling

Use the component's locked version and scripts first. The links below are usage
manuals, not additional source checkouts or permission to execute commands.

| Tool | In this repo | Usage manual |
| --- | --- | --- |
| Ruff | From `astarte/`, `uv run ruff check` checks lint and `uv run ruff format --check` checks formatting without rewriting files. `uv run ruff rule <CODE>` explains a diagnostic using the installed version. | [Linter](https://docs.astral.sh/ruff/linter/), [rule index](https://docs.astral.sh/ruff/rules/), [formatter](https://docs.astral.sh/ruff/formatter/) |
| uv and pytest | From `astarte/`, `uv sync --frozen` installs the locked environment; `uv run pytest` runs the service tests. | [uv project commands](https://docs.astral.sh/uv/guides/projects/), [pytest invocation](https://docs.pytest.org/en/stable/how-to/usage.html) |
| pnpm | From `iris/`, use the package scripts in `package.json`; `pnpm install --frozen-lockfile` installs without updating the lockfile. | [Install](https://pnpm.io/cli/install), [run](https://pnpm.io/cli/run) |
| Biome | `pnpm lint` checks Iris. `pnpm format` rewrites files; it is not a dry run. | [CLI](https://biomejs.dev/reference/cli/) |
| Vitest | `pnpm test` runs the Iris suite once, not in watch mode. | [CLI](https://vitest.dev/guide/cli) |
| Vite and Panda CSS | Use `pnpm dev` and `pnpm build` through React Router. The Iris `prepare` script runs Panda code generation. | [Vite guide](https://vite.dev/guide/), [Panda CLI](https://panda-css.com/docs/references/cli) |
| GitHub CLI | Use `gh pr checks` for a PR and `gh run view <id>` or `gh run watch <id>` for one specific workflow run. | [PR checks](https://cli.github.com/manual/gh_pr_checks), [run view](https://cli.github.com/manual/gh_run_view), [run watch](https://cli.github.com/manual/gh_run_watch) |

For Tailscale, use the [subnet router guide](https://tailscale.com/kb/1019/subnets)
and the [CLI reference](https://tailscale.com/kb/1080/cli).
For `pnpm typegen:api`, see the [openapi-typescript CLI](https://openapi-ts.dev/cli).
For CI builds, see [Docker's GitHub Actions guide](https://docs.docker.com/build/ci/github-actions/)
and the [build-push-action inputs and outputs](https://github.com/docker/build-push-action#usage).

See the [Astarte README](../../astarte/README.md) and
[Iris README](../../iris/README.md) for service setup and generated artifacts.
