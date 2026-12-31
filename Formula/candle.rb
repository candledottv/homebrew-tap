class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.15.0"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.0/candle-0.15.0-darwin-arm64.tar.gz"
      sha256 "19378b64215609df66f8fbd88e594503228c3a2da62c5e15d68c7049ef4d8609"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.0/candle-0.15.0-darwin-x64.tar.gz"
      sha256 "a99376a3f6740fa3b31ae22de64db406773c7ef805ef6bea0380ecdbd4925239"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.0/candle-0.15.0-linux-arm64.tar.gz"
      sha256 "eb103544b8cb5ebd743704184b3ea29566ce824acdd4a60fc1255e1ac3844941"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.0/candle-0.15.0-linux-x64.tar.gz"
      sha256 "b41b7d1810df19d5602d9287b3888cb0437bb6f6a6c58278a342c1eeebfba2f5"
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
