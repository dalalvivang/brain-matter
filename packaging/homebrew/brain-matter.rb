class BrainMatter < Formula
  desc "Zero-egress local-first AI Context Firewall & SQLite FTS5 MCP engine"
  homepage "https://github.com/dalalvivang/brain-matter"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.0/bm-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "45ce77f9f9c5752c94a78b086e3df2e0f30c37fa250356e69d7d0eda88fea7fe"
    else
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.0/bm-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "afadcc17bbacbaab24299421c92455c77e4f8b794ce03db40cc50acfcd2cad37"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.0/bm-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc7c7db635af0fa2fa350d6acd8d34330cc9a4e89cd0c1a0c8cf61756f97211d"
    end
  end

  def install
    bin.install "bm"
  end

  test do
    assert_match "bm 0.2.0", shell_output("#{bin}/bm --version")
  end
end
