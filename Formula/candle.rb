class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.88"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.88/candle-0.13.88-darwin-arm64.tar.gz"
      sha256 "8316cd66878bd5d42e0e6dee8c33773f96f8bcab43ab798fc7ea9c49fb4fd14e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.88/candle-0.13.88-darwin-x64.tar.gz"
      sha256 "0c9c8f42c84070f19c80b200dbd44d06798365cd0f1449dcf8fc3b28475ba84e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.88/candle-0.13.88-linux-arm64.tar.gz"
      sha256 "576cf6fc6c99a41913ab61d7098907a613fbe2f0744f8f20eae4a583643bf5fb"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.88/candle-0.13.88-linux-x64.tar.gz"
      sha256 "e47bfaa45390b5a7673914a6067105d1b00e3eb8580ede7b01ee67f59f3a12a5"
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
