# Brain Matter Package Manager Manifests

These manifests point strictly to the checksummed (SHA256SUMS.txt + SBOM + binary import audits) **public binary releases** hosted on [`dalalvivang/brain-matter`](https://github.com/dalalvivang/brain-matter/releases). Zero source code is exposed.

## Available Manifests
- **Scoop (Windows):** `packaging/scoop/brain-matter.json`
- **Homebrew (macOS / Linux):** `packaging/homebrew/brain-matter.rb`
- **WinGet (Windows):** `packaging/winget/dalalvivang.BrainMatter.*.yaml`

## Publishing Once Signing Certificates Are Active
1. **Homebrew Tap:** Create a public repo `dalalvivang/homebrew-tap`, copy `packaging/homebrew/brain-matter.rb` into `Formula/brain-matter.rb`, then users install via `brew install dalalvivang/tap/brain-matter`.
2. **Scoop Bucket:** Create a public repo `dalalvivang/scoop-bucket`, copy `packaging/scoop/brain-matter.json` into `bucket/brain-matter.json`, then users install via `scoop bucket add brain-matter https://github.com/dalalvivang/scoop-bucket && scoop install brain-matter`.
3. **WinGet:** Submit `packaging/winget/*.yaml` via a PR to `microsoft/winget-pkgs` under `manifests/d/dalalvivang/BrainMatter/<version>/` (after Authenticode signing is configured for fast automated validation).
