# Changelog

All notable changes to BloodGit (`bgit`) are documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/) (`0.x.y` pre-1.0).

## [0.2.1] - 2026-12-30

### Security
- **Path Traversal & `.git` Overwrite Protection (CVE-2014-9390)**: Rejects `..`, absolute paths, backslashes, Windows drive prefixes, `.git`/`.GIT`/`.git.`/`git~1`, and HFS+ zero-width/BOM `.git` variants in `parse_index`, `flatten_tree_modes`, `checkout_tree`, `materialize_file`, `cmd_merge`, `stash_apply`, `derive_clone_dir`, and `to_repo_rel_path`.
- **Symlink Directory Escape Protection (CVE-2024-32002)**: Verifies every ancestor directory via `lstat` before writing/deleting working-tree files and creates leaf files with `O_CREAT | O_EXCL` (`CreateNew`).
- **SSH Option Injection Fix (CVE-2017-1000117)**: Rejects leading `-` and shell/control characters in SSH user/host/path and passes `--` before the SSH target.
- **HTTP/HTTPS Hardening**: Blocks CRLF/NUL header injection, enforces `--proto =https --proto-redir =https --connect-timeout 30 --` on `curl`, caps HTTP/HTTPS response buffering at 256 MiB, and guards chunked-transfer size parsing against overflow.
- **Index Integrity & OOM DoS Guards**: Verifies trailing 20-byte SHA-1 in `parse_index` and caps pre-allocation hints/counts in `parse_index`, `parse_packfile`, `Repo.ingest_pack`, and `apply_git_delta`.
- **Refname & Config Injection Fixes**: Enforces `git-check-ref-format` on `update_ref`/`set_head_symref`/`fetch`, sanitizes reflog/signature newlines, rejects INI newlines in `GitConfig.set`, and escapes quotes/backslashes in `GitConfig.to_text`.

## [0.2.0] - 2026-12-30

### Added
- **Native Network Commands**: `ls-remote`, `clone` (`--bare`, `--depth N`, `-b`), `fetch` (`--tags`, `--prune`, `--depth N`), `pull` (`--ff-only`, `--no-ff`, `--squash`), and `push` (`-u`/`--set-upstream`, `-f`/`--force`, `--tags`, `--delete`/`-d`, fast-forward enforcement).
- **Four Native Transports**:
  - Local / `file://` direct ODB pack exchange.
  - Plain Smart HTTP (`http://`) via pure-Blood TCP (`std.sys.Dns` + `std.sys.Net`) with chunked transfer decoding and Basic Auth.
  - HTTPS Smart HTTP (`https://`) speaking pure-Blood `git.wire` over system TLS with `GITHUB_TOKEN`/`BGIT_TOKEN`/URL Basic Auth.
  - SSH (`git@host:path` and `ssh://...`) speaking pure-Blood `git.wire` pkt-line protocol directly over `/usr/bin/ssh` bidirectional pipes.
- **Client-Side Wire Protocol (`packages/git-wire`)**: Ref advertisement parser (Smart HTTP & raw SSH), `upload-pack` request/response with `side-band-64k` demux, `receive-pack` request/report-status parser, and multi-scheme remote URL parser.
- **Open-Source Metadata**: Added `LICENSE` (MIT), `CONTRIBUTING.md`, `SECURITY.md`, and `CHANGELOG.md`.

## [0.1.0] - 2026-12-30

### Added
- **Real `.git` Internals**: Binary `.git/index` v2/v3/v4 codec, zero-allocation `.gitignore` rule engine, `.git/config` & `~/.gitconfig` INI codec, parent-directory `.git` discovery, `gitdir:` pointer file support, shallow clone (`.git/shallow`) support, reflogs (`.git/logs/*`), and `refs/stash`.
- **Full Daily Porcelain CLI**: `status`, `add`, `rm`, `mv`, `commit`, `diff` (worktree, `--staged`, `A..B`, `--stat`, `--name-only`, `--name-status`), `show`, `branch`, `checkout`, `switch`, `restore`, `reset`, `merge` (fast-forward + line-level 3-way merge with conflict markers), `tag` (lightweight & annotated), `stash`, `blame`, `grep`, `config`, `remote`, `clean`, `reflog`, `repack`, `ls-files`, and full revision syntax (`HEAD~N`, `HEAD^`, `rev:path`, short SHAs).
- **Transparent Fallback**: Seamless `/usr/bin/git` passthrough for unsupported commands/flags (disable via `BGIT_NO_FALLBACK=1`).

### Performance
- OS-`mmap`ed packfile sessions (`OdbSession`) with O(log N) `OFS_DELTA` and `REF_DELTA` lookup.
- O(1) header peek for `cat-file -t`/`-s` without inflating blobs.
- O(1) identical-subtree skipping in tree diffs.
- 4-ary max-heap (`std.BinaryHeap`) commit graph walking with native `Oid` `Hash`/`Ord`.
- Integer-interned Myers diff with triangular trace storage.
- APFS-safe stat cache for `status` and `diff`.
