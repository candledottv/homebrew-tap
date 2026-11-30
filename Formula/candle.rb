class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.53"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.53/candle-0.13.53-darwin-arm64.tar.gz"
      sha256 "ededb6b24f56bca3fd390ad4fce0471b1b6d66c5e528f154d1eb8c5dfd8ce7fc"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.53/candle-0.13.53-darwin-x64.tar.gz"
      sha256 "24df17d49e8e330698d57cede0feee04ab5e8d5b4677f2a20591a5c0b6ecf9fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.53/candle-0.13.53-linux-arm64.tar.gz"
      sha256 "acc7188ff4e936bad3f2dd33ce69a04d55d192fcd71ab8955685be908c523a3f"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.53/candle-0.13.53-linux-x64.tar.gz"
      sha256 "81edada373402402ce5e1753178bb41e039f77a11b69d104c8056d933c3e73f2"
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
