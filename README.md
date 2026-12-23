# Brain Matter (`bm`)

**Local-First AI Context Firewall & Hybrid Knowledge Engine**

[![Brain Matter MCP server](https://mcprush.com/badge/brain-matter-mcp/card.svg)](https://mcprush.com/to/brain-matter-mcp?ref=badge)

Brain Matter (`bm`) is a **free, zero-egress proprietary Rust binary** (`#![forbid(unsafe_code)]`) serving an on-demand MCP `stdio` server and local SQLite FTS5 indexing engine at the **endpoint boundary** between your Markdown/CSV knowledge vault and AI assistants (Claude Desktop, Cursor, Windsurf, or local MCP hosts).

It gives AI agents millisecond BM25 search over local files **without leaking `.env` secrets, private directories, API keys, financial PII, or prompt-injection payloads into model context.**

![Brain Matter Live Context Firewall Demo](assets/demo.gif)

---

## Verify Zero-Egress Yourself

Because Community binaries are closed-source, Brain Matter publishes independent verification artifacts alongside every [`v0.2.2` release](https://github.com/dalalvivang/brain-matter/releases/tag/v0.2.2) so you never have to take our word for it:

- **Checksums:** [`SHA256SUMS.txt`](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/SHA256SUMS.txt) covering all 4 platform archives, 4 `.mcpb` bundles, the SBOM, and all 4 import audits.
- **SBOM:** [`bm-v0.2.2-sbom.cdx.json`](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-sbom.cdx.json) (CycloneDX 1.5 JSON for the Linux `x86_64` release build graph; every archive also bundles its target-specific `THIRD_PARTY_NOTICES.md`).
- **Binary Import-Table Reports (`0` network DLLs / libs, `0` host paths):**
  [`Windows x64`](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-verify-x86_64-pc-windows-msvc.txt) ·
  [`Linux x64`](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-verify-x86_64-unknown-linux-gnu.txt) ·
  [`macOS ARM64`](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-verify-aarch64-apple-darwin.txt) ·
  [`macOS x64`](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-verify-x86_64-apple-darwin.txt)
- **Airplane-Mode Check:** Disconnect Wi-Fi and run `bm demo` — `0` outbound telemetry, `0` live TCP/UDP sockets (verify with `Get-NetTCPConnection`, `netstat`, or `ss`).

---

## Four Non-Negotiable Invariants

1. **Zero Egress (Independently Verifiable):** 100% offline execution, zero telemetry, zero outbound HTTP/TCP sockets, and zero network DLLs/libraries in the binary import table.
2. **Zero Idle RAM:** Runs on demand over MCP `stdio` with no background daemon (`22.1 MiB` steady WS / `15.1 MiB` Private RSS across 500 active MCP requests; `0 MiB` when closed).
3. **Zero Lock-In:** Your source of truth stays plain Markdown and CSV files indexed into a rebuildable local WAL SQLite FTS5 file (`.brain-matter/index.db`).
4. **Fail-Closed 4-Layer Context Firewall:**
   - **Layer 1 (Structural Boundaries):** Canonical vault path-jailing (blocks `../`, drive prefixes, null bytes, symlinks, and NTFS junctions), `.bmignore` + built-in exclusions (`.env*`, `firewall.toml`, `.bmignore`, `.brain-matter/**`, `*.key`, `*.pem`, `*.p12`, `secrets/**`) checked against both requested and resolved paths, and YAML frontmatter gating (`bm_access: deny`, `sensitivity: secret`).
   - **Layer 2 (`aho-corasick` + Checksum PII Detectors):** Fast prefix screening for 20+ cloud, bot, webhook, database, and developer token formats (`AWS`, `GitHub`, `OpenAI`, `Stripe`, `Slack` tokens & webhooks, `Discord` bot tokens & webhooks, `Google`, `SendGrid`, `GitLab`, `NPM`, `HuggingFace`, `Shopify`, `DigitalOcean`, `Azure Storage`, broadened `Telegram` bot tokens, `Basic` Auth headers, `DB` connection strings, `JWT`, and complete/unclosed `PEM` blocks) plus mathematically validated `CREDIT_CARD` (Luhn + IIN), `AADHAAR` (Verhoeff), `IN_PAN`, `IN_GSTIN` (mod-36), `US_SSN` (SSA ranges + context), and `IBAN` (ISO 13616 Mod-97) across adjacent CSV/whitespace delimiters and multi-row CSV headers.
   - **Layer 3 (Context-Aware Shannon Entropy):** Detects high-entropy keys/tokens within 40 characters of sensitive fields (including URL query and trailing path parameters) while allowlisting UUIDv4s, SSH public keys, 40-char Git SHAs, 64-char SHA-256 digests, semver tags, file paths, and code identifiers.
   - **Layer 4 (Full-Chunk Enforcement & Isolation):** Inspects complete chunks with 4x over-fetch *before* snippet extraction (`redact` vs. `block` policy), collapses missing/denied errors to `"Document or chunk unavailable."`, and wraps both `search_vault` and `read_chunk` payloads inside `<bm_untrusted_document trust="data_only">` delimiters.

---

## Installing & Running Locally (`stdio` — No `npx` Required)

Brain Matter ships as a single self-contained native binary (no Node.js, Python, Docker, or cloud proxy required). Pick whichever path is fastest:

### 1. One-Click Claude Desktop Bundle (`.mcpb`)
Download the bundle for your OS from [`v0.2.2` Releases](https://github.com/dalalvivang/brain-matter/releases/tag/v0.2.2) and double-click (or drag into **Claude Desktop → Settings → Extensions**) to choose your vault folder with zero JSON editing (`bm serve --vault <dir>`):
- [Windows x64 (`bm-v0.2.2-x86_64-pc-windows-msvc.mcpb`)](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-x86_64-pc-windows-msvc.mcpb)
- [macOS Apple Silicon (`bm-v0.2.2-aarch64-apple-darwin.mcpb`)](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-aarch64-apple-darwin.mcpb)
- [macOS Intel (`bm-v0.2.2-x86_64-apple-darwin.mcpb`)](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-x86_64-apple-darwin.mcpb)
- [Linux x64 (`bm-v0.2.2-x86_64-unknown-linux-gnu.mcpb`)](https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-x86_64-unknown-linux-gnu.mcpb)

### 2. Scoop / Homebrew / WinGet Manifests
Manifests synced to `v0.2.2` SHA-256 hashes live under [`packaging/`](packaging/README.md):
- **Scoop (Windows — no clone required):**
  ```powershell
  scoop install https://raw.githubusercontent.com/dalalvivang/brain-matter/main/packaging/scoop/brain-matter.json
  ```
- *Download the platform `.zip`/`.tar.gz` directly from [`v0.2.2` Releases](https://github.com/dalalvivang/brain-matter/releases/tag/v0.2.2), or clone `dalalvivang/brain-matter` first to install via local Homebrew/WinGet manifests:*
- **Homebrew (macOS / Linux x64):** `brew install --formula ./packaging/homebrew/brain-matter.rb`
- **WinGet (Windows):** `winget install --manifest ./packaging/winget` *(enable local manifests via `winget settings --enable LocalManifestFiles` if needed)*

### 3. Direct Archive Download & Checksum Verification
Download your platform archive (`bm-v0.2.2-x86_64-pc-windows-msvc.zip`, `bm-v0.2.2-x86_64-unknown-linux-gnu.tar.gz`, `bm-v0.2.2-aarch64-apple-darwin.tar.gz`, or `bm-v0.2.2-x86_64-apple-darwin.tar.gz`) and `SHA256SUMS.txt` from [`v0.2.2` Releases](https://github.com/dalalvivang/brain-matter/releases/tag/v0.2.2):

- **Linux / macOS:**
  ```bash
  sha256sum -c SHA256SUMS.txt --ignore-missing
  tar -xzf bm-v0.2.2-x86_64-unknown-linux-gnu.tar.gz
  chmod +x bm-v0.2.2-*/bm
  ```
- **Windows (PowerShell):**
  ```powershell
  Get-FileHash .\bm-v0.2.2-x86_64-pc-windows-msvc.zip -Algorithm SHA256
  Get-Content .\SHA256SUMS.txt
  Expand-Archive .\bm-v0.2.2-x86_64-pc-windows-msvc.zip -DestinationPath .\bm
  ```

Place `bm` (`bm.exe`) on your `PATH`, then add this snippet to Claude Desktop, Cursor, or Windsurf (or point at `--config /path/to/vault/firewall.toml` for custom policy):

```json
{
  "mcpServers": {
    "brain-matter": {
      "command": "bm",
      "args": ["serve", "--vault", "/path/to/your/vault"]
    }
  }
}
```

Official MCP Registry metadata: [`server.json`](server.json) (`io.github.dalalvivang/brain-matter`).

---

## 60-Second Quickstart & Zero-Egress Check

Run the built-in offline demo in an isolated temporary directory first (safe to run completely offline / in Airplane Mode; touches zero personal files):

```bash
bm demo
```

Initialize and serve a real vault:

```bash
# 1. Create firewall.toml, .bmignore, and .brain-matter/
bm init --vault ./vault

# 2. Index Markdown and CSV documents incrementally (BLAKE3 + WAL FTS5)
bm index --config ./vault/firewall.toml

# 3. Audit excluded files, blocked frontmatter, and inline DLP rule hits in parallel (never prints raw secret values)
bm scan --dlp --summary --config ./vault/firewall.toml

# 4. Run a local search through all 4 firewall layers
bm search "deployment runbook" --config ./vault/firewall.toml

# 5. Start the on-demand MCP stdio server (or use zero-config: `bm serve --vault ./vault`)
bm serve --config ./vault/firewall.toml
```

---

## MCP Client Configuration

Ready-to-paste examples live under [`examples/mcp/`](examples/mcp/):

- **Claude Desktop:** [`examples/mcp/claude-desktop.json`](examples/mcp/claude-desktop.json)
- **Cursor:** [`examples/mcp/cursor.json`](examples/mcp/cursor.json)
- **Windsurf:** [`examples/mcp/windsurf.json`](examples/mcp/windsurf.json)
- **Ollama / Continue.dev / Local Hosts:** [`examples/mcp/ollama-mcp.md`](examples/mcp/ollama-mcp.md)

```json
{
  "mcpServers": {
    "brain-matter": {
      "command": "bm",
      "args": ["serve", "--config", "/path/to/your/vault/firewall.toml"]
    }
  }
}
```

MCP tools exposed (`read_only_hint = true`, zero write surface):
- `search_vault` — Ranked BM25 search inspecting full chunks through the 4-layer Context Firewall before returning bounded snippets wrapped in `<bm_untrusted_document>`.
- `read_chunk` — Path-jailed, redacted/blocked chunk reader wrapped in `<bm_untrusted_document>`.
- `list_sources` — Lists visible relative document paths (omits `.bmignore`d and `deny`/`secret` docs).
- `firewall_stats` — Non-identifying runtime status (detailed counters hidden unless `expose_firewall_stats_to_mcp = true`).

---

## Reproducible Benchmarks & Corpus Accuracy

Run the exact synthetic benchmark locally on any machine to verify performance against your own hardware:

```bash
bm bench --files 10000 --queries 100
```

> **Windows Note:** Windows Defender real-time scanning of freshly downloaded unsigned binaries creating 10,000 temp files can temporarily inflate cold-index wall time (`windows-latest` CI measures `1.21 s`). Pass `--check` to enforce strict exit-code gates in automation.

External `prowlbench` (`24,603` cases), `gitleaks 8.30.1`, `rg -m 5`, and `500`-request `serve` figures below were measured on the `v0.1.1` baseline on Windows `x86_64` (same core FTS5/DLP engine; `v0.2.x` adds `Discord`/`Telegram` bot-token detectors, `heading_path` DLP & isolation, symlink/entropy hardening, read-only `bm scan`, `#`/`?` vault path support, `bm serve --vault`, `.mcpb` bundles, Official MCP Registry `server.json`, CycloneDX SBOM, per-target import audits, and Scoop/Homebrew/WinGet manifests), while binary sizes reflect the published `v0.2.2` CI release builds (`0` network DLLs / `0` TCP or UDP sockets, `@modelcontextprotocol/inspector --cli --strict` `0` errors / `0` warnings):

| Metric | Measured Result | Comparison / Target |
| --- | --- | --- |
| Synthetic 10k `bm bench` (`v0.1.1` baseline) | `1.585 s` cold (`6,309 files/s`), `324.0 ms` no-op, Search `p50 = 7.649 ms` / `p99 = 13.266 ms`, Peak RSS `24.301 MiB` | `cold < 3.0 s`, `p99 < 15.0 ms` (**PASS**) |
| Parallel 10k CLI `bm scan --dlp` (`v0.1.1` baseline) | **`599.1 ms`** (`576.8 ms` `--summary`, `30.19 MiB` max RSS) | **`18.4×` faster** than `v0.1.0`; **`2.2×` faster than `gitleaks 8.30.1`** (`1,331.7 ms`) |
| 10k `bm search` vs. `ripgrep` (`v0.1.1` baseline) | **`57.6 ms`** (`13.00 MiB` max RSS) | **`5.0×` faster than `rg -m 5`** (`290.3 ms`, `15.12 MiB` RSS) with full 4-layer DLP |
| Live MCP `bm serve` (`500` requests, 10k vault, `v0.1.1` baseline) | `0` errors, `p50 = 2.553 ms`, `p99 = 14.409 ms`, steady `22.1 MiB` WS / `15.1 MiB` Private RSS, `10.5 ms` EOF exit | `0` idle MiB when closed |
| Stripped `bm` binary sizes (`v0.2.2` CI releases) | **`5.98–7.44 MiB`** (`5.98 MiB` macOS ARM64, `6.43 MiB` macOS x64, `7.15 MiB` Linux x64, `7.44 MiB` / `7,798,272` bytes Windows x64; bundled SQLite FTS5) | `< 12.0 MiB` (`0` network DLLs verified in `bm-v0.2.2-verify-*.txt`) |
| Golden Redaction Corpus (`548` synthetic cases) | `100.000%` recall (`278/278`), `0.000%` FP (`0/270`) | `>= 99%` recall, `< 1%` FP |
| External `Lercas/prowlbench` (`24,603` multilingual cases, `v0.1.1` baseline) | **`0` panics**, `49,791 cases/s`, **`93.843%` Prec / `59.854%` Rec / `73.090%` F1** (`83.93%` T1, `0.00%` FP on `540` SSH pubkeys) | Beats `gitleaks 8.30.1` on 2k slice (`73.25%` vs. `55.77%` F1) |

---

## Feedback, Security & Documentation

- [Threat Model & Explicit Non-Goals](docs/THREAT_MODEL.md)
- [Security Policy & PoC Triage Rules](SECURITY.md)
- [Changelog](CHANGELOG.md)
- [Third-Party Notices](THIRD_PARTY_NOTICES.md)
- [Package Manager Manifests](packaging/README.md)
- **Issues & DLP Edge Cases:** Submit bug reports, hardware benchmarks, or synthetic DLP false-positive / false-negative cases via [GitHub Issues](https://github.com/dalalvivang/brain-matter/issues).

## License

Brain Matter Community (`bm`) is **free for local use** (zero-egress, no account, no cloud gateway) under the terms in [LICENSE-COMMUNITY.md](LICENSE-COMMUNITY.md); **air-gapped Pro/Enterprise licensing** (encrypted vault at rest, Office/PDF ingestion, tamper-evident audit chains, and offline commercial `.lic` licensing) is available directly via [GitHub](https://github.com/dalalvivang/brain-matter) / maintainer contact.
