# Security Policy

## Scope

Brain Matter (`bm`) is a free, zero-egress proprietary Rust endpoint Context Firewall and SQLite FTS5 knowledge engine designed to keep secrets, private directories, and untrusted prompt payloads away from Model Context Protocol (MCP) clients.

Security-relevant components include:
- **Context Firewall (Layers 1–4):** Canonical path jailing, `.bmignore` enforcement, YAML frontmatter access/sensitivity gating, Layer 2 Aho-Corasick + checksum PII detectors, Layer 3 context-aware Shannon entropy detection, Layer 4 redaction/blocking, and `<bm_untrusted_document>` isolation.
- **Knowledge Indexer:** Safe SQLite FTS5 query sanitization (`sanitize_fts_query`), full-chunk inspection before snippet extraction, and malformed-file quarantine.
- **MCP & CLI Surface:** Non-enumerating error collapsing and clean `stdio` JSON-RPC framing with zero outbound network sockets.

All core engine code is compiled in Rust with `#![forbid(unsafe_code)]`.

## Supported Versions

| Version | Supported |
| --- | --- |
| `0.2.x` | Yes (latest `v0.2.*` Community release) |
| `0.1.x` | Security fixes migrated to `0.2.x` |

## Reporting a Vulnerability

Please do **not** open a public GitHub Issue for an unpatched security vulnerability.

Instead, report privately via **GitHub Security Advisories** (`Security` -> `Advisories` -> `Report a vulnerability` on `github.com/dalalvivang/brain-matter`).

### Required Proof-of-Concept & Anti-AI-Slop Triage Policy

To protect maintainer time and ensure fast remediation, **every security report MUST include a minimal, reproducible local Proof-of-Concept**:
1. Exact `bm` version (`bm --version`) and target OS/architecture.
2. Exact command executed (for example, `bm search`, `bm scan --dlp`, or an MCP `stdio` JSON-RPC payload).
3. A minimal synthetic text or vault fixture reproducing the bypass, leakage, path escape, or crash.
4. Expected firewall behavior vs. actual observed output.

Unverified automated scanner dumps, theoretical claims lacking a local reproduction case, and hallucinated AI-generated vulnerability reports will be closed immediately without triage.

## Out-of-Scope / Non-Goals

See [docs/THREAT_MODEL.md](docs/THREAT_MODEL.md) for explicit trust boundaries. Brain Matter operates at the MCP/endpoint context layer and does not replace OS file permissions, full-disk encryption, kernel sandboxes, or upstream API provider authentication.
