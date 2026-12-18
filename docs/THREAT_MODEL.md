# Brain Matter Threat Model

Brain Matter (`bm`) is an endpoint **Context Firewall** sitting between a local knowledge vault (Markdown and CSV files) and local or cloud MCP AI clients.

## Assets & Trust Boundaries

1. **Protected Vault Files & Credentials:** `.env*`, `*.key`, `*.pem`, `*.p12`, `secrets/**`, custom `.bmignore` exclusions, `bm_access: deny` / `sensitivity: secret` notes, and inline secrets/PII inside otherwise non-secret notes.
2. **Untrusted Data Boundary:** Arbitrary Markdown/CSV files written by humans, synced from external tools, or clipped from the web may contain accidental secrets or adversarial prompt-injection text.
3. **Caller Boundary (MCP Client / Agent):** Considered curious-but-untrusted for confidential files and potentially manipulable by injected document text.

---

## Threats Mitigated

| Threat Vector | Defense Mechanism | Firewall Layer / Stage |
| --- | --- | --- |
| Path traversal (`../`, drive prefixes, null bytes, symlink & NTFS junction escapes) | Component-by-component canonicalization verified under canonical `vault_root` on both requested and resolved paths | Layer 1 (Path Jail) |
| Excluded secret file leaks (`.env`, `.pem`, `.key`, `.bmignore` aliases) | Layer 1 built-in blocked globs + `.bmignore` checked against both requested and canonical relative paths | Layer 1 (Ignore Rules & Pipeline) |
| Existence enumeration side channels | Out-of-vault, ignored, access-denied, and missing documents collapse to uniform `"Document or chunk unavailable."`; detailed audit stats are hidden unless explicitly opted in | MCP Server & Config |
| Accidental API keys, PEM blocks & JWT leakage in indexed prose | Layer 2 `aho-corasick` prefix pre-filter + regex/header decoders + fail-closed unclosed PEM matching (`PRIVATE_KEY_BLOCK`) | Layer 2 (Structured Detectors) |
| Financial & identity PII leaks (Cards, Aadhaar, PAN, GSTIN, US SSN, IBAN) | Strict Luhn + IIN, Verhoeff, base-36 mod-36, SSA ranges, ISO 13616 Mod-97 + local/CSV header word-boundary proximity checks + non-consuming adjacent delimiter scanning | Layer 2 (Checksum Validators) |
| Unknown high-entropy secrets in configs or URL query strings | Layer 3 context-aware Shannon entropy gate (`>= 4.2` mixed `len>=20`, `>= 3.5` hex `len>=32`) with strict segment-scoped allowlists for UUIDv4, Git SHA-1, SHA-256/BLAKE3, semver, paths, and identifiers | Layer 3 (Entropy Gate) |
| Snippets hiding secrets outside match window | Full chunks are inspected by Layers 2–4 before extracting a bounded 240-char snippet, with 4x candidate over-fetch past blocked hits | Search & Layer 4 Pipeline |
| Indirect prompt injection inside notes/CSV | Both `search_vault` and `read_chunk` escape nested closing tags and wrap payloads in `<bm_untrusted_document trust="data_only">` delimiters | Layer 4 & MCP Serializer |
| FTS5 syntax crashes & column probes | Query sanitizer strips column prefixes (`content:...`) and quotes Unicode alphanumeric tokens safely | Index Query Sanitizer |
| Malformed UTF-8 / YAML corrupting search availability | Malformed files are isolated in SQLite `quarantine` table without halting batch indexing | Knowledge Indexer |

---

## Explicit Non-Goals

Brain Matter does **not** defend against:
1. **Malicious Local Code Execution / Compromised Host OS:** If another local process has read access to the user's filesystem, it can read raw `.md` files directly without calling `bm`. Brain Matter governs what crosses the **AI/MCP context interface**, not OS-level MAC/sandbox isolation.
2. **Encrypted Secrets Outside Supported Scanners:** Custom proprietary binary formats, encrypted archives, or unstructured plain-English secrets (e.g., `"my password is correct horse battery staple"`) lacking entropy or structured signatures.
3. **100% Elimination of Prompt Injection Downstream:** `<bm_untrusted_document>` isolation materially hardens agent context boundaries, but downstream LLM compliance ultimately depends on the model and host client.
4. **Network Gateway Auth / Multi-User RBAC (Community Edition):** The Community Edition binds strictly to local `stdio` MCP (`0` listening ports). Multi-user HTTP/RBAC/audit-log features live outside Community Edition.
5. **Local Index Encryption at Rest (Community Edition):** In Community Edition, `.brain-matter/index.db` stores unencrypted local chunks on disk (protected by OS file permissions and `.bmignore`) because DLP redaction executes dynamically at query and MCP serialization time rather than mutating source files.
