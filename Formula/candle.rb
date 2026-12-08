class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.77"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.77/candle-0.13.77-darwin-arm64.tar.gz"
      sha256 "2eb049cbcf3b9170577926a07c98e9a6364cf0779b2126d3a416204c1d259583"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.77/candle-0.13.77-darwin-x64.tar.gz"
      sha256 "8ba9e241661c5387449d35a6ea217d3b48cc715d9f21898567aae158ce6b0f5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.77/candle-0.13.77-linux-arm64.tar.gz"
      sha256 "7c89ec8bbc63ba78cd9c8ac0b4fd386534206f10c5ed543db11c472f054787dd"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.77/candle-0.13.77-linux-x64.tar.gz"
      sha256 "e6a67704304bc4db58ddab50febb247fe7504343d57d1c30675044fbaa165ce6"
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
