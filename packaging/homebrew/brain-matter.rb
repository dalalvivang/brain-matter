class BrainMatter < Formula
  desc "Zero-egress local-first AI Context Firewall & SQLite FTS5 MCP engine"
  homepage "https://github.com/dalalvivang/brain-matter"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.1/bm-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "cfe811f576fe56107f84b7bf2679e2d37dba7f735f01146f43977c3b51867bad"
    else
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.1/bm-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "207da6636a2e9b83ff7cd871bb4e17048341308a762bf15ac22b3b4c47bbda59"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dalalvivang/brain-matter/releases/download/v0.2.1/bm-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5cd11ddf5b2e050d0b31a36a0c28a226c41acd6669a3cb3a3b867247c0f325e0"
    end
  end

  def install
    bin.install "bm"
  end

  test do
    assert_match "bm 0.2.1", shell_output("#{bin}/bm --version")
  end
end
