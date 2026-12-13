class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.87"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.87/candle-0.13.87-darwin-arm64.tar.gz"
      sha256 "23e76e04b078fde6572cfbd770c3439b91ae0dc43a80905607f2354dfb77a9f5"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.87/candle-0.13.87-darwin-x64.tar.gz"
      sha256 "60684e86bc8da59504bf777b7b4e3b917c1d14d5118f7e02ed8d426f5593428b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.87/candle-0.13.87-linux-arm64.tar.gz"
      sha256 "64543398fe907ebcacb75f6490cc2b3f4cb8827929bddda64ebeaa94e6bfd03e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.87/candle-0.13.87-linux-x64.tar.gz"
      sha256 "eb15142757e18385bfeca65f8032a09dba5157975645897f23bf99b5b5b9aa23"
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
