class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.106"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.106/candle-0.13.106-darwin-arm64.tar.gz"
      sha256 "1b37e60b7b6923242ba2d1d337202c767f7afb75f962fee961479a79d6fb444a"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.106/candle-0.13.106-darwin-x64.tar.gz"
      sha256 "2050284fa1e61591c71464814139f56c6def56a582f6b8bcf09c041d9b92dd6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.106/candle-0.13.106-linux-arm64.tar.gz"
      sha256 "9b68ce0bfcd7dd6c5d91ecac4460a06d23026922e695271e7753cd2346d80d4d"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.106/candle-0.13.106-linux-x64.tar.gz"
      sha256 "262690d753b66d7cfc8e1f7f4b0fe8d3c2ed8b1e805cc07a19855b342860706e"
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
