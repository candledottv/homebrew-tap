class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.69"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.69/candle-0.13.69-darwin-arm64.tar.gz"
      sha256 "38ef1b1f8cc7a32ce2be697aa6993663cd8fca844842c5885af11eab8785d13e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.69/candle-0.13.69-darwin-x64.tar.gz"
      sha256 "68e2a50e88944dd0ffcf9f86e1f5241eba76c3ea771650825e839c4a6b8e9c55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.69/candle-0.13.69-linux-arm64.tar.gz"
      sha256 "2539bdfd24577f780f45c2287298ad910f093d079555f776276b1fc798635e84"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.69/candle-0.13.69-linux-x64.tar.gz"
      sha256 "081c6bd94c6adf678fae835e73b828229fd19e1adebea53f69326ef9bd648a5b"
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
