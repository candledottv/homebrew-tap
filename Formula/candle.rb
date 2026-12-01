class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.58"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.58/candle-0.13.58-darwin-arm64.tar.gz"
      sha256 "528057d248a9667e3fe27af101566b96e3d6779ad591a328d9409f3de47d5974"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.58/candle-0.13.58-darwin-x64.tar.gz"
      sha256 "8dd40604a707b43299252e3818cc7cd19905706e7856c9c45d9a1872161543b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.58/candle-0.13.58-linux-arm64.tar.gz"
      sha256 "dad248083634c86976b187d621f52d0eea4003bb25c0950206d9b36a39c37a16"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.58/candle-0.13.58-linux-x64.tar.gz"
      sha256 "3423aa9c9b5cfa1f05f98dac16982364faa102c8e9fef55bfb23784e7e751fd6"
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
