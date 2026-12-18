class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.100"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.100/candle-0.13.100-darwin-arm64.tar.gz"
      sha256 "880db79a9a8f2f475b099d57e33ab053df6e0933482217623211765df5fc686e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.100/candle-0.13.100-darwin-x64.tar.gz"
      sha256 "c9d81f01bf1a7471eb240f572f94c9cb16ddfd436587bae607e6be34dd4cbe90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.100/candle-0.13.100-linux-arm64.tar.gz"
      sha256 "def82f97923c514217caad44c8ff18120deb9bab23c24e1239c50caabcdd339b"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.100/candle-0.13.100-linux-x64.tar.gz"
      sha256 "b3a4fdf904ffee930c350fc0f9e698cf54b46e9abd7754ba2b86521d59aca3f2"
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
