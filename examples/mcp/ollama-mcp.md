# Connecting Brain Matter (`bm`) to Ollama & Local MCP Hosts

Any local LLM client or agent host supporting Model Context Protocol (MCP) `stdio` transport (such as **Open WebUI + mcpo**, **AnythingLLM**, **Continue.dev**, **Zed**, or **Claude Code**) can launch `bm serve` directly on demand with zero background daemon or open TCP ports.

## 1. Initialize & Index Your Vault Once

```bash
bm init --vault ~/vault
bm index --config ~/vault/firewall.toml
bm scan --dlp --config ~/vault/firewall.toml
```

## 2. Standard MCP `stdio` Launch Command

- **Command:** `bm` (or full path to installed `bm` / `bm.exe` binary)
- **Args:** `serve --config ~/vault/firewall.toml`
- **Transport:** `stdio` (JSON-RPC 2.0 over stdin/stdout; exits cleanly on stdin EOF)

## 3. Example Continue.dev / Generic Local MCP Client Snippet

```json
{
  "experimental": {
    "modelContextProtocolServers": [
      {
        "transport": {
          "type": "stdio",
          "command": "bm",
          "args": ["serve", "--config", "/path/to/your/vault/firewall.toml"]
        }
      }
    ]
  }
}
```

> **Note:** On startup, `bm serve` synchronizes any changed Markdown/CSV files via parallel BLAKE3 hashing before handling the first MCP call, while strictly suppressing non-JSON-RPC output on `stdout`.
