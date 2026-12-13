class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.86"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.86/candle-0.13.86-darwin-arm64.tar.gz"
      sha256 "c4ac249292790b86babaebeef470db1af4146c133819a3a2f2c53a97b834b1da"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.86/candle-0.13.86-darwin-x64.tar.gz"
      sha256 "dae149068b10e010fa419a0ceca2c2cf579cc0e38d12ffdca7337d0d38378501"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.86/candle-0.13.86-linux-arm64.tar.gz"
      sha256 "f1204d74049aa5de9888c60f9aad045e47eec9029fa98ee5ecce49bcbbd0726b"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.86/candle-0.13.86-linux-x64.tar.gz"
      sha256 "62075940c8f0bf9febff53cb3d39a88db72a16ac999426f20c86c5409eff45a2"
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
