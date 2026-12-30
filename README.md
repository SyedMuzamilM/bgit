# BloodGit (`bgit`) — Pure-Blood Git Engine & CLI

[![License: MIT](https://img.shields.io/badge/License-MIT-crimson.svg)](LICENSE)
[![Release](https://img.shields.io/badge/Release-v0.2.1-red.svg)](https://github.com/SyedMuzamilM/bgit/releases/tag/v0.2.1)
[![Built with Blood](https://img.shields.io/badge/Built%20with-Blood%200.0.19-darkred.svg)](ARCHITECTURE.md)

**Release:** [`v0.2.1`](https://github.com/SyedMuzamilM/bgit/releases/tag/v0.2.1) (`bgit version 0.2.1`) · **License:** [MIT](LICENSE)
**Toolchain:** Pure Blood `std` only (`blood 0.0.19`) — zero `unsafe`, zero C files, zero external dependencies.

> [!WARNING]
> **Experimental Software Warning:** `bgit` is an early, experimental pure-Blood implementation of Git that reads and writes real `.git` directories directly (`.git/index`, loose objects, packfiles, refs, reflogs, and `.git/config`). While verified against `/usr/bin/git fsck --full --strict`, **do not rely on it as your sole VCS for irreplaceable work without backups or a remote**. Keep an escape hatch alias (`alias realgit="/usr/bin/git"`) and always double-check destructive operations (`reset --hard`, `clean -f`, `merge`).

---

## Overview

BloodGit is a monorepo containing:
- **`bgit` (`apps/bgit`)**: A blazing-fast, `.git`-compatible native Git CLI powered by OS-`mmap`ed packfiles, an APFS-safe stat cache, O(1) identical-subtree diff skipping, and transparent `/usr/bin/git` passthrough for network/exotic operations.
- **`git.core` (`packages/git-core`, `caps: []`)**: Pure, deterministic Git data structures & codecs — SHA-1 OIDs (`Hash`/`Ord`), loose objects, trees, commits, binary `.git/index` (v2/v3/v4), `.gitignore` matcher, `.git/config` INI codec, integer-interned Myers diff + unified hunks + line-level 3-way merge, Packfile v2 + delta codec, and Packfile Index v2 (`.idx`).
- **`git.odb` (`packages/git-odb`)**: Memory-mapped `OdbSession` object database, parent-directory `.git` discovery, shallow clone support, 4-ary max-heap commit graph walker, working-tree status/add/checkout/reset/stash/reflog engine.
- **`git.wire` (`packages/git-wire`, `caps: []`)**: Smart HTTP pkt-line, ref advertisement, `git-upload-pack`, and `git-receive-pack` codecs.
- **`forge` (`apps/forge`) & `forge-*` packages**: Pure-Blood ISG/SSR Git hosting platform serving Smart HTTP `git clone`/`git push` and a web UI.

See [ARCHITECTURE.md](ARCHITECTURE.md) for package contracts and engineering laws.

---

## Release Notes

### `v0.2.1` — Security Hardening Release
- **Path Traversal & `.git` Overwrite Defense (CVE-2014-9390)**: Added strict `git.core.is_safe_repo_path` / `is_safe_path_component` blocking `..`, `/abs`, `\`, Windows drive prefixes, `.git`, `.GIT`, `.git.`, `git~1`, and HFS+ zero-width/BOM `.git` variants across tree parsing, `.git/index`, `checkout`, `clone`, `merge`, `stash`, and pathspecs.
- **Symlink Directory Escape Defense (CVE-2024-32002)**: `verify_safe_worktree_target` walks every parent directory via `lstat` before writing/deleting and opens leaf files with `O_CREAT | O_EXCL` (`CreateNew`), preventing malicious trees from writing outside the repo through symlinked directories.
- **SSH & HTTPS Transport Hardening (CVE-2017-1000117)**: Validates SSH `user`, `host`, and `path` (rejecting leading `-` and shell/control chars), passes `--` before host/URL in both `/usr/bin/ssh` and `/usr/bin/curl`, restricts `curl` redirects to `=https` with `--connect-timeout 30`, rejects HTTP CRLF header injection, caps response size at 256 MiB, and guards chunked-transfer integer overflow.
- **Integrity & DoS Hardening**: Enforced trailing SHA-1 checksum verification in `parse_index`, blocked pre-allocation OOM bombs (`count = 0xFFFFFFFF`) in `parse_index`, `parse_packfile`, `Repo.ingest_pack`, and `apply_git_delta`.
- **Refname & Config Injection Hardening**: Full `git-check-ref-format` validation in `Repo.update_ref` / `set_head_symref` / `fetch` (blocking arbitrary `.git/config` overwrites and `FETCH_HEAD` injection), plus INI newline rejection and proper quote/backslash escaping in `GitConfig`.

### `v0.2.0` — Native Network Commands (`ls-remote`, `clone`, `fetch`, `pull`, `push`)
- **Native Git Wire Client (`packages/git-wire`)**: Added pure-Blood client-side ref advertisement parser (Smart HTTP & raw SSH streams), `git-upload-pack` request/response codec with `side-band-64k` demultiplexing and `--depth` shallow negotiation, `git-receive-pack` request/report-status parser, and multi-scheme remote URL parser.
- **Four Native Transports (`apps/bgit/src/transport.blood`)**:
  - **Local / `file://`**: Direct local ODB pack exchange with zero network overhead.
  - **Plain Smart HTTP (`http://`)**: 100% pure-Blood TCP HTTP/1.1 client over `std.sys.Dns` + `std.sys.Net` (chunked transfer decoding, Basic Auth, zero subprocesses).
  - **HTTPS Smart HTTP (`https://`)**: Pure-Blood `git.wire` framing + packfile codec over system TLS (`/usr/bin/curl`), supporting redirects and `GITHUB_TOKEN` / `BGIT_TOKEN` / URL Basic Auth.
  - **SSH (`git@host:path` & `ssh://...`)**: Pure-Blood `git.wire` pkt-line protocol directly over `/usr/bin/ssh` bidirectional pipes (verified live against GitHub).
- **Five New Native CLI Commands**: `ls-remote`, `clone` (`--bare`, `--depth N`, `-b`), `fetch` (`--tags`, `--prune`, `--depth N`), `pull` (`--ff-only`, `--no-ff`, `--squash`), and `push` (`-u`/`--set-upstream`, `-f`/`--force`, `--tags`, `--delete`/`-d`, fast-forward enforcement).

### `v0.1.0` — Full `.git` Engine & 10x–1,000x Performance Overhaul
- **Real `.git` Compatibility**: Added native binary `.git/index` (v2/v3/v4 read, canonical v2 write), `.gitignore` (wildcards, negation `!`, dir-only `/`, anchored `/`, `**/`), `.git/config` + `~/.gitconfig` INI parsing/writing, parent-directory repo discovery, `gitdir:` pointer files, shallow clone (`.git/shallow`) support, reflogs (`.git/logs/*`), and standard `refs/stash`.
- **Full Daily Porcelain CLI**: Added `status`, `add`, `rm`, `mv`, `commit`, `diff` (working tree, `--staged`, `A..B`, `--stat`, `--name-only`, `--name-status`), `show`, `branch`, `checkout`, `switch`, `restore`, `reset`, `merge` (fast-forward + line-level 3-way merge with conflict markers), `tag` (lightweight + annotated), `stash`, `blame`, `grep`, `config`, `remote`, `clean`, `reflog`, `repack`, `ls-files`, and full revision parsing (`HEAD~N`, `HEAD^`, `rev:path`, short SHAs).
- **10x–1,000x Architecture Speedups**:
  - Replaced per-object full-packfile heap reads with OS `mmap` (`OdbSession`) + O(log N) direct `OFS_DELTA` and `REF_DELTA` resolution.
  - O(1) header peek for `cat-file -t` / `-s` without inflating blobs.
  - O(1) identical-subtree skipping in tree diffs.
  - 4-ary max-heap (`std.BinaryHeap`) commit graph walking with native `Oid` `Hash`/`Ord` (zero hex-string map key allocations).
  - Integer-interned Myers diff with triangular trace storage.
  - Zero-allocation `.gitignore` globbing and stat-cached `status`/`diff` (skips reading/hashing unchanged files).
- **Seamless Drop-In Fallback**: Network/remote and unsupported commands/flags transparently invoke `/usr/bin/git` with inherited TTY/stdio (set `BGIT_NO_FALLBACK=1` for strict native-only mode).

---

## Benchmarks

Measured with `BGIT_NO_FALLBACK=1` (release build `--release --opt=3 --lto=thin`, median of 7 runs on Apple Silicon macOS) on a real **6,994-file repository with 64 MB of packfiles** and a **50-commit / 400-file packed repository**:

| Benchmark | Old `bgit` | `bgit v0.2.0` | `/usr/bin/git` | `bgit` vs C `git` |
|---|---:|---:|---:|---:|
| `cat-file -t HEAD` (64 MB packs) | 8.68 ms | **2.44 ms** | 7.88 ms | **3.2x faster** |
| `ls-tree HEAD` (64 MB packs) | 13.79 ms | **2.33 ms** | 7.52 ms | **3.2x faster** |
| `rev-parse HEAD` | 2.24 ms | **2.27 ms** | 6.96 ms | **3.1x faster** |
| `ls-tree -r HEAD` (6,994 files) | — | **4.53 ms** | 10.95 ms | **2.4x faster** |
| `log -n 50` (50 packed commits) | 7.21 ms | **2.55 ms** | 10.64 ms | **4.2x faster** |
| `diff HEAD` (400 packed files, bare) | 7.66 ms | **4.35 ms** | 10.90 ms | **2.5x faster** |
| `log -n 20` (shallow 64 MB packs) | failed | **5.07 ms** | 9.46 ms | **1.9x faster** |
| `diff` (6,994 files, clean worktree) | — | **10.84 ms** | 12.58 ms | **1.2x faster** |
| `status -s` (6,994 files, clean) | — | **29–33 ms** | 28–30 ms | **~1.0x parity** |

---

## Implementation Status

### Native Pure-Blood Commands
| Category | Commands | Status |
|---|---|---|
| **Setup & Config** | `init [--bare]`, `config [--global\|--list\|--unset]`, `remote [-v\|add\|remove\|get-url\|set-url]` | Native |
| **Working Tree & Staging** | `status [-s\|-b\|--porcelain\|-uno]`, `add [-A\|-u\|-f]`, `rm [--cached\|-r]`, `mv`, `clean [-n\|-f]` | Native |
| **History & Diff** | `commit [-m\|-a\|--amend\|--allow-empty]`, `diff [--staged\|A..B\|--stat\|--name-only\|--name-status]`, `log [-n\|--oneline\|--stat\|-p\|A..B]`, `show`, `blame`, `grep [-n\|-l]`, `reflog` | Native |
| **Branching & Merging** | `branch [-d\|-D\|-m\|-a\|-r\|--show-current]`, `checkout [-b\|-- <files>]`, `switch [-c\|-d]`, `restore [--staged\|--source]`, `reset [--soft\|--mixed\|--hard]`, `merge [--ff-only\|--no-ff\|--squash\|--abort]` | Native |
| **Tags, Stash & Packing** | `tag [-a -m\|-d]`, `stash [push\|list\|pop\|apply\|drop]`, `repack` | Native |
| **Network & Remotes** | `ls-remote [--heads\|--tags]`, `clone [--bare\|--depth\|-b]`, `fetch [--tags\|--prune\|--depth]`, `pull [--ff-only\|--no-ff\|--squash]`, `push [-u\|-f\|--tags\|--delete]` (Local, `http://`, `https://`, SSH) | Native |
| **Plumbing** | `hash-object [-w\|--stdin]`, `cat-file -t\|-s\|-p\|-e`, `ls-tree [-r\|--name-only]`, `ls-files [-s\|-m\|-o]`, `show-ref [--heads\|--tags]`, `rev-parse [--short\|--abbrev-ref\|--show-toplevel\|--git-dir\|--verify]` | Native |

### What Is Missing (Currently Delegated to `/usr/bin/git`)
Unless `BGIT_NO_FALLBACK=1` is set, `bgit` automatically delegates the following unsupported features to `/usr/bin/git`:
- **Protocol v2 / Credential Helpers / Partial Clones**: Git wire protocol v2 (`--filter=blob:none`, partial/promisor clones), interactive OS credential helpers (for private HTTPS without `GITHUB_TOKEN`/`BGIT_TOKEN` or SSH keys), and `clone --recurse-submodules` / `--mirror`.
- **History Rewriting & Patch Workflows**: `rebase` (including `-i`, `pull --rebase`), `cherry-pick`, `revert`, `am`, `apply`, `format-patch`, `bisect`, `range-diff`, `filter-branch`.
- **Advanced Repo Features**: `submodule`, `worktree`, `sparse-checkout`, `notes`, `archive`, `bundle`, `lfs`, `gc` / `fsck` / `prune`.
- **Interactive & Editor Flows**: `commit` without `-m` (launching `$EDITOR`), `add -p` / `add -i`, `checkout -p`, `difftool`, `mergetool`.
- **Advanced Flags & Extensions**:
  - `log --graph`, `--format` / `--pretty`, `--all`, `--decorate`, `--follow`, `--author`, `--since`, `-S` / `-G` pickaxe.
  - `diff` rename/copy detection (`-M` / `-C`), word-diff, custom `-U` context, `--no-index`.
  - Git hooks execution (`.git/hooks/pre-commit`, `commit-msg`, etc.).
  - GPG / SSH commit & tag signing (`-S`, `--gpg-sign`).
  - Index extensions (`TREE` cache-tree, `UNTR` untracked cache, `FSMN` fsmonitor) on write — `bgit` reads indexes containing extensions cleanly and writes canonical v2 indexes.
  - SHA-256 object format repositories (`extensions.objectFormat = sha256`) and multi-pack-index (`MIDX`) / commit-graph files.
  - Git attributes (`.gitattributes` CRLF/clean/smudge filters).

---

## Build, Test & Install

### Build & Test
```sh
# Run all tests (git-core, git-odb, git-wire, bgit, forge)
blood test apps/bgit packages/git-core packages/git-odb packages/git-wire apps/forge

# Build optimized release binary
blood build bgit.main --release --opt=3 --lto=thin -o bin/bgit
```

### Use `bgit` as a Drop-In Replacement for `git`
```sh
cp bin/bgit ~/.local/bin/bgit
chmod +x ~/.local/bin/bgit

# Add to ~/.zshrc or ~/.bashrc
alias git="bgit"
alias realgit="/usr/bin/git"
```

- Run with `BGIT_NO_FALLBACK=1 bgit <cmd>` to enforce strict pure-Blood native execution without ever invoking `/usr/bin/git`.
- Run `realgit <cmd>` anytime to bypass the alias and call `/usr/bin/git` directly.

---

## Project Docs & Community
- [ARCHITECTURE.md](ARCHITECTURE.md) — Monorepo package contracts and engineering laws
- [CHANGELOG.md](CHANGELOG.md) — Version history
- [CONTRIBUTING.md](CONTRIBUTING.md) — Development setup, testing, and PR guidelines
- [SECURITY.md](SECURITY.md) — Security model and vulnerability reporting

## License
MIT License — Copyright (c) 2026 Syed Muzamil. See [LICENSE](LICENSE) for details.
