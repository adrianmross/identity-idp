# Agent notes

## Running the dev stack

Use the detached devenv stack, not `make run` / `foreman` (those print to a
terminal and keep no logs, and the process-compose TUI needs a tty):

    make up           # postgres, redis, web, worker, js, css; logs in log/dev/
    make ps           # process states
    make logs P=web   # recent log lines (P=web|worker|js|css|all, N=100)
    make logs-errors  # error-looking lines across all processes
    make down         # stop everything
    make doctor       # checks the checkout is ready (deps, config, db)

Run `make doctor` first in a fresh worktree: it lists what is missing
(`make setup` for config, keys, db; `npm ci`; `bundle install`).

After changing code, check `make logs-errors` before declaring a change works in
the running app.

Log lines in `log/dev/*.log` are JSON-wrapped by devenv's task runner;
`bin/dev-logs` unwraps them. Use it rather than reading the files raw.

## Commits

The `detect-secrets` pre-commit hook resolves its binary by absolute store path,
so plain `git commit` works from any shell once `devenv shell` has run once in
the worktree (it installs the hook config). Do not use `--no-verify`.
