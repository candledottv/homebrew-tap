class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.14.0"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.14.0/candle-0.14.0-darwin-arm64.tar.gz"
      sha256 "73fad8cc9adb6a72504fcd42212a5551068d8913fcd94c8521dee642eae7c806"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.14.0/candle-0.14.0-darwin-x64.tar.gz"
      sha256 "3d5678874e2f65f9851fcb501292f953e603207d6036e96ad290b6f1ad04f46f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.14.0/candle-0.14.0-linux-arm64.tar.gz"
      sha256 "35cfe383e3f4a202508a3db0d0cc74a70c8992152f6dd120413a10df83e2f43d"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.14.0/candle-0.14.0-linux-x64.tar.gz"
      sha256 "3b64a15fa98d5a506d7c651a36d766f15a5d6076c5c97e9fc2c20f6948594868"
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
