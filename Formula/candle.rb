class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.80"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.80/candle-0.13.80-darwin-arm64.tar.gz"
      sha256 "abed53a9af1ca55e3816ac67bcb2b7ba099fc8dd8e460cd68701f0e538d093a7"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.80/candle-0.13.80-darwin-x64.tar.gz"
      sha256 "7c63a5aa33b26ff91c722b5dc1aadaeb13f9dc600078f02f024fd9886a2a89e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.80/candle-0.13.80-linux-arm64.tar.gz"
      sha256 "ea08b29a972590326c5a30c9b5677731ca3a1e10a91e7ef3a83d6b76935f8f27"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.80/candle-0.13.80-linux-x64.tar.gz"
      sha256 "083c3ca298305623a081b73e23ef4b4931c054dc3958c34d5534d932208d09a9"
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
