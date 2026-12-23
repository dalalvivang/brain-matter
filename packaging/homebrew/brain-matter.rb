class BrainMatter < Formula
  desc "Zero-egress local-first AI Context Firewall & SQLite FTS5 MCP engine"
  homepage "https://github.com/dalalvivang/brain-matter"
  version "0.2.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "53bc75ce3c197c8725c0e0cdd98c382a7690e10f23f95718cb7a88f4b7f844de"
    else
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "6090cdc1fb8dab7b5da58ec43c06a95c8351fc0b42441e9086ed5226b4c45cbf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.2/bm-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f26aa93e5417acbce2755b4cfeaa5cce0abcf41e58a1eec0fa94eca168b0f2a"
    end
  end

  def install
    bin.install "bm"
  end

  test do
    assert_match "bm 0.2.2", shell_output("#{bin}/bm --version")
  end
end
