class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.112"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.112/candle-0.13.112-darwin-arm64.tar.gz"
      sha256 "fd5ce678e94a2f865d213c51b053a4d7931fc20b49a2cc0c344d67b073873035"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.112/candle-0.13.112-darwin-x64.tar.gz"
      sha256 "a552e3067928e3fd8b4d9226efa452d493bda5ca6986c95eaa66c3040ddd0a2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.112/candle-0.13.112-linux-arm64.tar.gz"
      sha256 "18c2fc0db402a5c6aa801549554338593dd850c5d1c21929dc8e2247f707b61e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.112/candle-0.13.112-linux-x64.tar.gz"
      sha256 "a82848eb472ffdc0ce9fbfe88aa63b4a6eb2967c5f00e190a9a16596bb2a4e96"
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
