class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.65"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.65/candle-0.13.65-darwin-arm64.tar.gz"
      sha256 "c651e6a1442df4efb60ed561d95819532bc16df39451f94c0372060f12152192"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.65/candle-0.13.65-darwin-x64.tar.gz"
      sha256 "6f3c06169c55801cbaea2284f3d17b9a33013882cad487c613ba562cbb18e52f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.65/candle-0.13.65-linux-arm64.tar.gz"
      sha256 "fca08af80ceb9d14e162fbe8708f7cc82a2f0b4257b4377d8da32b305ca3a197"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.65/candle-0.13.65-linux-x64.tar.gz"
      sha256 "cca75bfc8f046c0944b256b81ba8844b54c34d944566bee5db86a8965120e23a"
    end
  end

  def install
    bin.install "candle"
    # Beside candle in the Cellar, which is where the CLI looks after resolving its own real path.
    bin.install "candle-fido2"
    # The signed Secure Enclave helper (Ember Phase 2 PR F) is in the darwin tarballs only when the
    # release's policy said "signed"; the CLI looks for it in libexec beside bin.
    libexec.install "candle-enclave.app" if File.exist?("candle-enclave.app")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/candle --version")
    assert_match version.to_s, shell_output("#{bin}/candle-fido2 --version")
  end
end
