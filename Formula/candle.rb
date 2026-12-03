class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.66"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.66/candle-0.13.66-darwin-arm64.tar.gz"
      sha256 "04f7648ad39bb5fbc9c90fe74cda7388d32d9f0a732aa8f908d833155d0da6e4"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.66/candle-0.13.66-darwin-x64.tar.gz"
      sha256 "0857bf53f3fb356b8713a2edac5d8ea2c9a066b7d1677a1da2011ccebf8c0d5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.66/candle-0.13.66-linux-arm64.tar.gz"
      sha256 "bd5c96dd0d6f06115f8662f41a4712149f7c10c6f56a8fffe034097523781fa9"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.66/candle-0.13.66-linux-x64.tar.gz"
      sha256 "35a41e1eddb697b6c00c9f966d879153a747d558c57b3ad54203c859c6f08328"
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
