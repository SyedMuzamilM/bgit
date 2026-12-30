# Security Policy

## Supported Versions
BloodGit (`bgit`) is currently pre-1.0 experimental software. Security fixes are applied to the latest `0.x` release on `main`.

| Version | Supported |
|---|---|
| `0.2.x` | Yes |
| `< 0.2.0` | No |

## Security Considerations
- **Pure-Blood Memory Safety**: `git-core`, `git-odb`, `git-wire`, and `bgit` use zero `unsafe` code and bounded zlib/packfile decompression caps (`MAX_PACK_OBJ_SIZE`, `MAX_DELTA_DEPTH`).
- **Path & Symlink Containment**: Tree/index/worktree operations validate every path component against traversal and `.git` variants (including case-insensitive APFS/NTFS and HFS+ ignorable codepoints), verify all parent directories via `lstat` before materializing files, and create regular files with `O_CREAT | O_EXCL`.
- **Transport Hardening**: SSH rejects leading `-` / metacharacters in user, host, and path and terminates option parsing with `--`. HTTP/HTTPS rejects CRLF/NUL injection, caps responses at 256 MiB, enforces `--proto =https --proto-redir =https --connect-timeout 30 --` on `curl`, and verifies `.git/index` & packfile SHA-1 checksums.
- **Credentials & Tokens**: When using HTTPS remotes with `GITHUB_TOKEN` or `BGIT_TOKEN`, tokens are passed in HTTP headers only and never written to `.git/config` or stdout/stderr. Never embed tokens in tracked files or commit messages.

## Reporting a Vulnerability
Please **do not** open a public GitHub issue for security vulnerabilities (such as packfile parser crashes/DoS, path traversal during `checkout`/`clone`, or command injection in transport URLs).

Instead, report vulnerabilities privately via GitHub Security Advisories on `SyedMuzamilM/bgit` or by contacting the maintainer directly. Please include reproduction steps and any sample `.git`/packfile payload if applicable.
