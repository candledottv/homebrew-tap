class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.105"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.105/candle-0.13.105-darwin-arm64.tar.gz"
      sha256 "c3e38826ccd149c6126af00af5a8040b9e1fa9b84e37d6879e63ca8fa49e9271"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.105/candle-0.13.105-darwin-x64.tar.gz"
      sha256 "bafe8a99a6fce1cab71c42c120574598858659d5eb4e4b24a5b3cd4aade12375"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.105/candle-0.13.105-linux-arm64.tar.gz"
      sha256 "33f273166f48a20966b426f93b9a2b5289dcc9dc88276076a9cc8b8628807b56"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.105/candle-0.13.105-linux-x64.tar.gz"
      sha256 "f1f2c79fae8a3bf56eaea612642c5ad445b31d59a9be8c6168dea0d047e598ba"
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
