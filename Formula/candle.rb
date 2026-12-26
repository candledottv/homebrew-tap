class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.107"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.107/candle-0.13.107-darwin-arm64.tar.gz"
      sha256 "9c56db926ad5c6e2af6ea0213258c16ee8863d39ac0f2ad403231df18b0bba69"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.107/candle-0.13.107-darwin-x64.tar.gz"
      sha256 "c89332edf9c9894ad845a0e8abea834784a2ad098ebe7b4e23b79f0abfa482d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.107/candle-0.13.107-linux-arm64.tar.gz"
      sha256 "e8600f6a4d2ec7c51ea7d044735705c7cec752af4730e4484ba2f4abee0727e3"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.107/candle-0.13.107-linux-x64.tar.gz"
      sha256 "60d39db2f551ba1c87c71c06b86688419200289127a6fdfa3b629d22504c2e0e"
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
