# Changelog

All notable changes to **Brain Matter (`bm`)** will be documented in this file.

## [0.2.1] - 2026-12-21

### Added
- **Zero-Config `bm serve --vault <dir>` Mode:** Start the read-only MCP `stdio` server directly against any Markdown/CSV folder without requiring a pre-created `firewall.toml` (auto-creates `.brain-matter/` and applies built-in Layer 1 exclusions and `.bmignore` if present; loads `<dir>/firewall.toml` when present).
- **One-Click `.mcpb` MCP Bundles & Official MCP Registry Support:** Added per-target `bm-v0.2.1-<target>.mcpb` bundles (`manifest_version: "0.4"`) for one-click Claude Desktop installation alongside `server.json` for the Official MCP Registry (`registry.modelcontextprotocol.io`).

### Security & Fixes
- **Hard Layer 1 Config Exclusion:** Added `firewall.toml`, `.bmignore`, and `.brain-matter/**` to built-in hard exclusions, `default_blocked_globs()`, and starter `.bmignore` templates so config and ignore files can never be indexed or exposed via MCP.
- **Cleaner MCP `tools/list` JSON Schema:** Added `#[serde(default)]` to optional nullable fields in `search_vault` and `list_sources`, removing `limit` and `path_prefix` from `"required"` while preserving `anyOf` nullable branches.
- **Cross-Compiled Notices Fix (`x86_64-apple-darwin`):** Passed `--target` through `xtask notices` to `cargo metadata --filter-platform` so cross-compiled Intel macOS archives accurately list `cpufeatures@0.3.2`.

## [0.2.0] - 2026-12-19

### Added
- **Legal & Supply-Chain Transparency:**
  - Bundled `LICENSE-COMMUNITY.md` and auto-generated `THIRD_PARTY_NOTICES.md` inside every release archive (replacing the legacy root `LICENSE` file).
  - Added CycloneDX 1.5 JSON SBOM (`bm-v0.2.0-sbom.cdx.json`) and per-target zero-egress import-table verification reports (`bm-v0.2.0-verify-<target>.txt`) as release artifacts.
  - Added secret-gated Ed25519 checksum signing (`SHA256SUMS.txt.sig`), Windows Authenticode signing, macOS Developer ID signing/notarization, and optional GitHub Artifact Attestations (for Enterprise Cloud private repos).
- **Package Manager Manifests:** Added ready-to-publish Scoop (`packaging/scoop/brain-matter.json`), Homebrew (`packaging/homebrew/brain-matter.rb`), and WinGet (`packaging/winget/`) manifests pointing strictly to public binary releases.
- **Expanded Bot-Token DLP Detection:** Added snowflake-validated `DISCORD_BOT_TOKEN` detection (decoding base64 user IDs to 15–21 ASCII digits + entropy check) and broadened `TELEGRAM_BOT_TOKEN` detection beyond `:AA` with mixed-class Shannon entropy gating to minimize false positives.
- **Private Dual-Edition Split:** Established strict link-time isolation between the public Community binary (`bm`) and private-only Pro extensions (encrypted at-rest index, tamper-evident hash-chained audit logs, and extended document parsers), enforced by automated binary symbol auditing on every CI and release build.

### Fixed
- **CI Reliability (`windows-latest`):** Serialized live MCP subprocess tests to eliminate scheduler contention against strict EOF-exit (`< 100 ms`) and RSS checks on 2-vCPU CI runners.

## [0.1.1] - 2026-12-18

### Fixed
- **P0 Multilingual UTF-8 Char-Boundary Fix (Context Firewall):** Replaced all unaligned byte-offset slices in the entropy allowlist and redaction-marker scanner with char-boundary-safe slicing and slice-prefix checks, eliminating panics when multi-byte UTF-8 characters (Devanagari, Japanese, Chinese, Cyrillic, accented Latin, emoji) appear near high-entropy tokens.
- **Layer 3 URI Trailing-Credential Guard:** Stopped path-slash allowlisting from exempting high-entropy credentials embedded in URL paths after `api_key=`, `token=`, `secret=`, `password=`, `passwd=`, `pwd=`, or `key=`.
- **MCP Schema Portability Warnings:** Converted optional nullable tool parameters in `search_vault` and `list_sources` to single-type `anyOf` JSON Schema branches (`0` errors, `0` warnings under `@modelcontextprotocol/inspector --cli --strict`).

### Added
- **Expanded Layer 2 Developer Secret Detectors:** Added `DB_CONNECTION_STRING` (filtering bracketed/dummy placeholders), `SLACK_WEBHOOK`, `DISCORD_WEBHOOK`, `HUGGINGFACE_TOKEN`, `SHOPIFY_TOKEN`, `DIGITALOCEAN_TOKEN`, `AZURE_STORAGE_KEY`, `TELEGRAM_BOT_TOKEN`, and decoded `BASIC_AUTH_HEADER` detectors gated cleanly behind Aho-Corasick prefixes.
- **Hard-Negative False-Positive Reduction:** Allowlisted SSH public key lines (`ssh-ed25519`, `ssh-rsa`, `ecdsa-sha2-*`, `sk-*`) across chunk splits, braced/compact trace/request UUIDs, and tightened classic `gh[pous]_*` (36 chars) and `github_pat_*` (22 + 59 chars) lengths against near-miss false positives.
- **Parallel `bm scan --dlp` & `bm bench --check`:** Parallel directory traversal + multi-core per-file DLP scanning with buffered stdout (plus `--summary` flag), and `--check` gating on `bm bench` so interactive runs report `PASS`/`WARN` cleanly on Defender-throttled workstations while CI enforces strict budgets.

## [0.1.0] - 2026-12-18 (Community Release)

### Added
- **Memory-Safe Pure-Rust Core (`#![forbid(unsafe_code)]`):** Zero network DLLs, zero outbound sockets, and zero idle RAM in CLI and MCP `stdio` modes.
- **Fast Incremental Knowledge Engine:** Parallel BLAKE3 change detection, WAL SQLite FTS5 indexing (statically bundled SQLite), heading-aware Markdown and header-preserving CSV chunking, quarantined error isolation, and dedicated WAL read-only querying.
- **4-Layer Context Firewall:**
  - Layer 1: Canonical vault path-jail (blocking traversal, null bytes, Windows drive prefixes, symlinks, and NTFS junctions), `.bmignore` / built-in secret exclusions checked against both requested and canonical relative paths, and fail-closed YAML frontmatter gating (`bm_access: deny`, `sensitivity: secret`).
  - Layer 2: `aho-corasick` prefix pre-filter gating cloud/API secret detectors (AWS, GitHub, OpenAI, Stripe, Slack, Google, SendGrid, GitLab, NPM, JWT, complete & unclosed PEM blocks) plus mathematically validated PII detectors (`CREDIT_CARD`, `AADHAAR`, `IN_PAN`, `IN_GSTIN`, `US_SSN`, `IBAN`) with non-consuming adjacent delimiter boundaries and multi-row CSV header proximity context.
  - Layer 3: Context-aware Shannon entropy gate (`HIGH_ENTROPY_SECRET`) catching unknown keys (including `api_key=...` query params and adjacent secrets) while allowlisting UUIDv4, 40-char Git SHAs, 64-char SHA-256 digests, semver strings, paths, and identifiers.
  - Layer 4: Overlapping span prioritization, fail-closed UTF-8 bounds checking, `"redact"` vs. `"block"` policy enforcement, full-chunk inspection with 4x over-fetch prior to snippet extraction, and `<bm_untrusted_document trust="data_only">` isolation in both `search_vault` and `read_chunk`.
- **Official MCP `stdio` Server (`bm serve`):** Zero idle RAM when closed, low steady-state RSS across active requests, non-enumerating errors.
- **CLI (`bm`):** `init`, `index`, `search`, `scan --dlp`, `serve`, `bench`, and self-contained `demo`.
- **Cross-Platform Community Archives & MCP Client Snippets:** Verified Linux, Windows, and macOS release archives with `SHA256SUMS.txt` and ready-to-paste snippets for Claude Desktop, Cursor, Windsurf, and Ollama/Continue hosts.
