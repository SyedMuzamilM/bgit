# BloodGit — Pure-Blood Git Engine & ISG/SSR Git Hosting Platform

Monorepo root: `/Users/syedmuzamilm/work/opensource/blood-thig/bloodgit`
Toolchain: `blood 0.0.19` (`/Users/syedmuzamilm/.blood/bin/blood`)

## Global Engineering Laws (All Helium Builders MUST Follow)
1. **100% Pure Blood `std` only** — zero `unsafe`, zero C files, zero external dependencies.
2. `git-core`, `git-wire`, `forge-cache`, and `forge-ssr` MUST stay `caps: []` (pure, deterministic, sandboxed).
3. Explicit `pub` on exported items/fields, `priv` on hidden items/fields. No `let mut`, no `/* */`, no `as` casts, use `.len()` (not `.len`).
4. Always run commands with your own isolated store `--db /tmp/bgit-db-<name>` so parallel Helium builders never contend on `.blood/store`.
5. Only edit files inside your assigned package directory!

## Package Contracts

### 1. `git.core` (`packages/git-core`, `caps: []`, `namespace git.core`)
- `@derive(Eq, Show, Copy) pub struct Oid { pub bytes: [u8; 20] }`
  - `Oid.zero() -> Oid`, `Oid.is_zero(o: Oid) -> bool`, `Oid.from_hex(s: str) -> Oid fails { std.Malformed }`, `Oid.to_hex(o: Oid) -> str`, `Oid.short_hex(o: Oid) -> str` (7 chars), `Oid.hash_object(kind: ObjectKind, payload: [u8]) -> Oid` (computes real Git SHA-1 `"<kind> <len>\0" + payload`!).
- `@derive(Eq, Show, Copy) pub enum ObjectKind { Blob, Tree, Commit, Tag }`
  - `ObjectKind.as_str(k) -> str`, `ObjectKind.from_bytes(bs: [u8]) -> Option<ObjectKind>`, `ObjectKind.pack_type(k) -> u8` (1=Commit, 2=Tree, 3=Blob, 4=Tag), `ObjectKind.from_pack_type(t: u8) -> Option<ObjectKind>`.
- `pub struct LooseObject { pub kind: ObjectKind, pub payload: Vec<u8> }`
  - `encode_loose(kind: ObjectKind, payload: [u8]) -> Vec<u8>` (zlib-compressed Git loose object via `std.compress.deflate.deflate_zlib`!)
  - `decode_loose(compressed: [u8]) -> LooseObject fails { std.Malformed }` (via `std.compress.deflate.inflate_zlib`!)
- Tree model:
  - `@derive(Eq, Show) pub struct TreeEntry { pub mode: u32, pub name: str, pub oid: Oid }` (`0o100644` file, `0o100755` exec, `0o040000` dir, `0o120000` symlink)
  - `TreeEntry.is_dir(e: TreeEntry) -> bool`, `TreeEntry.mode_str(e: TreeEntry) -> str`
  - `parse_tree(payload: [u8]) -> Vec<TreeEntry> fails { std.Malformed }`
  - `encode_tree(entries: Vec<TreeEntry>) -> Vec<u8>` (canonical Git tree sort: dirs sort as `name + "/"`, files as `name`!)
- Commit model:
  - `@derive(Eq, Show) pub struct Signature { pub name: str, pub email: str, pub timestamp: i64, pub tz: str }`
  - `@derive(Eq, Show) pub struct Commit { pub tree: Oid, pub parents: Vec<Oid>, pub author: Signature, pub committer: Signature, pub message: str }`
  - `Commit.subject(c: Commit) -> str`
  - `parse_commit(payload: [u8]) -> Commit fails { std.Malformed }`
  - `encode_commit(c: Commit) -> Vec<u8>`
- Diff engine:
  - `@derive(Eq, Show, Copy) pub enum DiffOp { Context, Added, Removed }`
  - `@derive(Eq, Show) pub struct DiffLine { pub op: DiffOp, pub old_line: u64, pub new_line: u64, pub text: str }`
  - `pub struct FileDiff { pub additions: u64, pub deletions: u64, pub lines: Vec<DiffLine> }`
  - `diff_lines(old_text: str, new_text: str) -> FileDiff`
- Packfile v2 codec (`src/pack.blood`):
  - `pub struct PackEntry { pub kind: ObjectKind, pub oid: Oid, pub payload: Vec<u8> }`
  - `build_packfile(entries: [PackEntry]) -> Vec<u8>` (valid `"PACK"` v2 header + varint type/size + zlib streams + 20-byte SHA-1 trailer — directly readable by real `git index-pack` / `git clone`!)
  - `parse_packfile(pack: [u8]) -> Vec<PackEntry> fails { std.Malformed }` (verifies `"PACK"` v2 + trailing SHA-1 + inflates non-delta AND resolves `OFS_DELTA` (type 6) & `REF_DELTA` (type 7) delta instructions so real `git push` packs work natively!)

### 2. `git.odb` (`packages/git-odb`, `deps: [git.core]`, `namespace git.odb`)
- `pub struct Repo { pub git_dir: str, pub work_dir: Option<str>, pub bare: bool }`
- `Repo.init_bare(path: str) -> Repo needs { std.sys.Fs } fails { std.sys.IoError }`
- `Repo.init(path: str) -> Repo needs { std.sys.Fs } fails { std.sys.IoError }`
- `Repo.open(path: str) -> Repo needs { std.sys.Fs } fails { std.sys.IoError }` (handles both bare repo dir & `.git` subdir!)
- `Repo.write_object(r: Repo, kind: git.core.ObjectKind, payload: [u8]) -> git.core.Oid needs { std.sys.Fs } fails { std.sys.IoError }`
- `Repo.read_object(r: Repo, oid: git.core.Oid) -> git.core.LooseObject needs { std.sys.Fs } fails { std.sys.IoError, std.Malformed }` (reads loose object AND falls back to `.pack`/`.idx` in `objects/pack/`!)
- `Repo.has_object(r: Repo, oid: git.core.Oid) -> bool needs { std.sys.Fs }`
- `Repo.ingest_pack(r: Repo, pack: [u8]) -> Vec<git.core.Oid> needs { std.sys.Fs } fails { std.sys.IoError, std.Malformed }`
- `Repo.collect_reachable(r: Repo, wants: [git.core.Oid], haves: [git.core.Oid]) -> Vec<git.core.PackEntry> needs { std.sys.Fs } fails { std.sys.IoError, std.Malformed }`
- Refs (`HEAD`, `refs/heads/*`, `refs/tags/*`, `packed-refs`):
  - `@derive(Eq, Show) pub struct RefEntry { pub name: str, pub oid: git.core.Oid }`
  - `Repo.head_ref(r: Repo) -> str needs { std.sys.Fs } fails { std.sys.IoError }` (e.g. `"refs/heads/main"`)
  - `Repo.resolve_ref(r: Repo, refname: str) -> Option<git.core.Oid> needs { std.sys.Fs }`
  - `Repo.update_ref(r: Repo, refname: str, oid: git.core.Oid) needs { std.sys.Fs } fails { std.sys.IoError }` (atomic write + rename!)
  - `Repo.delete_ref(r: Repo, refname: str) needs { std.sys.Fs } fails { std.sys.IoError }`
  - `Repo.list_refs(r: Repo) -> Vec<RefEntry> needs { std.sys.Fs }`
- High-level repo queries:
  - `pub struct CommitSummary { pub oid: git.core.Oid, pub commit: git.core.Commit }`
  - `Repo.walk_commits(r: Repo, start: git.core.Oid, max_count: u64) -> Vec<CommitSummary> needs { std.sys.Fs } fails { std.sys.IoError, std.Malformed }`
  - `Repo.resolve_tree_path(r: Repo, tree_oid: git.core.Oid, path: str) -> Option<git.core.TreeEntry> needs { std.sys.Fs }`
  - `Repo.list_tree(r: Repo, tree_oid: git.core.Oid) -> Vec<git.core.TreeEntry> needs { std.sys.Fs } fails { std.sys.IoError, std.Malformed }`
  - `pub struct ChangedFile { pub path: str, pub status: str, pub old_oid: Option<git.core.Oid>, pub new_oid: Option<git.core.Oid>, pub diff: git.core.FileDiff }`
  - `Repo.diff_commit(r: Repo, oid: git.core.Oid) -> Vec<ChangedFile> needs { std.sys.Fs } fails { std.sys.IoError, std.Malformed }`

### 3. `git.wire` (`packages/git-wire`, `deps: [git.core]`, `caps: []`, `namespace git.wire`)
- pkt-line codec: `pkt_line(data: [u8], mut out: std.bytes.Bytes)`, `pkt_str(s: str, mut out: std.bytes.Bytes)`, `pkt_flush(mut out: std.bytes.Bytes)`, `PktItem { Data(Vec<u8>), Flush, Delim }`, `parse_pkt_lines(input: [u8]) -> (Vec<PktItem>, u64) fails { std.Malformed }`.
- Smart HTTP `info/refs`:
  - `pub struct RefAdvertisement { pub head_symref: str, pub refs: Vec<AdvRef> }` (`AdvRef { pub name: str, pub oid: git.core.Oid }`)
  - `encode_upload_pack_refs(adv: RefAdvertisement) -> Vec<u8>` (with `# service=git-upload-pack\n`, `0000`, capabilities `symref=HEAD:... ofs-delta side-band-64k no-progress agent=bloodgit/0.1`)
  - `encode_receive_pack_refs(adv: RefAdvertisement) -> Vec<u8>` (with `# service=git-receive-pack\n`, `0000`, capabilities `report-status delete-refs ofs-delta agent=bloodgit/0.1`)
- `git-upload-pack` request parser & response encoder:
  - `pub struct UploadPackReq { pub wants: Vec<git.core.Oid>, pub haves: Vec<git.core.Oid>, pub use_sideband: bool }`
  - `parse_upload_pack_req(body: [u8]) -> UploadPackReq fails { std.Malformed }`
  - `encode_upload_pack_resp(pack: [u8], use_sideband: bool) -> Vec<u8>` (`NAK\n` + raw pack or side-band-64k `\x01` chunks + `0000`!)
- `git-receive-pack` request parser & response encoder:
  - `pub struct RefUpdateCmd { pub old_oid: git.core.Oid, pub new_oid: git.core.Oid, pub refname: str }`
  - `pub struct ReceivePackReq { pub commands: Vec<RefUpdateCmd>, pub pack_bytes: Vec<u8>, pub report_status: bool }`
  - `parse_receive_pack_req(body: [u8]) -> ReceivePackReq fails { std.Malformed }`
  - `encode_receive_pack_resp(unpack_ok: bool, results: [(str, Option<str>)]) -> Vec<u8>`

### 4. `forge.cache` (`packages/forge-cache`, `caps: []`, `namespace forge.cache`)
- **ISG (Incremental Static Generation) + Immutable Content-Addressed Wire Cache!**
- Every cached entry stores a **pre-encoded full HTTP/1.1 wire response** (`Vec<u8>`) keyed by:
  - Immutable OID keys (`"imm:<kind>:<oid>:<path>"`) — never expire (only LRU-evicted if capacity exceeded)!
  - Branch/Repo ISG keys (`"isg:<repo_key>:<gen>:<route>"`) where `gen` is a monotonic per-repo generation counter bumped O(1) on every `git push` or issue/PR write — giving **instant zero-staleness invalidation on push** without scanning the cache!
- Supports `Stale-While-Revalidate` metadata (`created_ms`, `revalidate_ms`, `Fresh` / `Stale` / `Miss`!) + atomic lock-free cache stats (`hits`, `misses`, `isg_generations`, `immutable_hits`, `bytes_cached`)!

### 5. `forge.http`, `forge.db`, `forge.ssr`, `apps/bgit`, `apps/forge`, `apps/forge-bench`
- `forge.http`: Ultra-fast SIMD HTTP/1.1 engine + multi-core `SO_REUSEPORT` Poll reactor + `send_vectored2` (`writev`) + pipelining + binary request bodies up to 64 MiB (for `git push` packs!) + `Metrics`.
- `forge.db`: Persistent JSONL WAL + in-memory indexed store (`Users`, `Repos`, `Issues`, `PullRequests`, `Comments`, `Stars`) with `Store.Live(dir)` and `Store.Memory` for zero-disk deterministic tests!
- `forge.ssr`: GitHub/Linear-grade dark UI built in 100% pure Blood (`HtmlBuf` SIMD `u8x32` escaping + Markdown README renderer + multi-language syntax highlighter + unified diff viewer + live ISG HIT/MISS & render-time badge on every page!).
- `apps/bgit`: Native `bgit` CLI compatible with real Git repositories!
- `apps/forge`: Full BloodGit Hosting Platform binary serving BOTH real `git clone`/`git push` Smart HTTP AND ISG+SSR Web UI + JSON API!
- `apps/forge-bench`: Measures Cold SSR (real Git ODB + inflate + syntax highlight + HTML) vs Warm ISG (pre-encoded wire bytes) vs Immutable OID pipelined throughput!
