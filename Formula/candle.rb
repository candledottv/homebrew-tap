class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.103"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.103/candle-0.13.103-darwin-arm64.tar.gz"
      sha256 "d9498595314e5fe3a16434ec95152bcbdd57c9ba60201ee5ad9ee272bb44d97f"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.103/candle-0.13.103-darwin-x64.tar.gz"
      sha256 "500c71b3eb4ffbd9eef67eaebdb194fa6c808f2cd958e0276bad7ed8a3744246"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.103/candle-0.13.103-linux-arm64.tar.gz"
      sha256 "e4ce422bdc60a1fd19b4f1e79c2e1f6aa4ead32df9b8b2dcdfca9b4051d272e2"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.103/candle-0.13.103-linux-x64.tar.gz"
      sha256 "b779e73b3d829638d26c98bce82e5580f458c1ff7f35f96dba566482b51fe5e0"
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
