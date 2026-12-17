class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.94"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.94/candle-0.13.94-darwin-arm64.tar.gz"
      sha256 "be5cd34402e421c8d029b7624cf6c980ef3863ce33dc66eac2593a8f40f61198"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.94/candle-0.13.94-darwin-x64.tar.gz"
      sha256 "eaa4e2fc2ef7edd29382d40b63f268457a17ab59eb038c6aae717d831cd0e30e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.94/candle-0.13.94-linux-arm64.tar.gz"
      sha256 "5a5f4c0763f637c121ef60a1558c2ef18497e4d9d46bd5bb5ec21c6750fb29dc"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.94/candle-0.13.94-linux-x64.tar.gz"
      sha256 "6b155b25ed6146a3454e94221ead16c60c3352af27b3318e305a9003ef958415"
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
