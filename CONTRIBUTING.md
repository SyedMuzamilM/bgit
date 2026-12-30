# Contributing to BloodGit (`bgit`)

Contributions, bug reports, benchmarks, and interoperability tests are welcome!

## Engineering Principles
1. **100% Pure Blood `std` only** — zero `unsafe`, zero C files, zero external dependencies.
2. **Pure Core Packages** — `packages/git-core`, `packages/git-wire`, `packages/forge-cache`, and `packages/forge-ssr` must stay `caps: []` (pure, deterministic, sandboxed).
3. **Real `.git` Interoperability** — every object, `.git/index` write, ref update, packfile, and wire packet must pass `/usr/bin/git fsck --full --strict`.
4. **No Silent Regressions** — any new CLI command or flag must be tested with `BGIT_NO_FALLBACK=1` so native behavior is verified without falling back to `/usr/bin/git`.

## Development Setup

### Prerequisites
- `blood` toolchain (`0.0.19` or compatible)
- `/usr/bin/git` (for interoperability verification)

### Running Tests
Use an isolated `--db` path when running commands in parallel:
```sh
blood --db /tmp/bgit-db-dev test apps/bgit packages/git-core packages/git-odb packages/git-wire apps/forge
```

### Building the Release Binary
```sh
blood --db /tmp/bgit-db-dev build bgit.main --release --opt=3 --lto=thin -o bin/bgit
```

### Verifying Interoperability
Before opening a PR, verify that repositories mutated by `bgit` remain 100% valid under standard Git:
```sh
BGIT_NO_FALLBACK=1 ./bin/bgit status -s
/usr/bin/git fsck --full --strict
```

## Pull Request Checklist
- [ ] All workspace tests pass (`blood test ...`).
- [ ] Pure packages remain `caps: []`.
- [ ] New commands/flags include unit tests and real-Git interop verification.
- [ ] `README.md` status/missing-features tables are updated if capabilities changed.
