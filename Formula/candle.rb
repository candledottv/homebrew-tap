class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.75"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.75/candle-0.13.75-darwin-arm64.tar.gz"
      sha256 "9d7cbfc46291915460ad9b48875fbac703aaa492045efa7e1174dc9ae8bd7178"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.75/candle-0.13.75-darwin-x64.tar.gz"
      sha256 "cd625dfecfe365a901ee3796621abb6aef6151d53e3141ad901e979333252d58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.75/candle-0.13.75-linux-arm64.tar.gz"
      sha256 "a99b722f4182014a57ef970f02b89d33e2c53f4a1c9eb2e6644cdda8bd9318a7"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.75/candle-0.13.75-linux-x64.tar.gz"
      sha256 "b273eb12222fa8b6b8a4b4bdf010a32ed4ede7ad2b6f7b7907fbb8f711eb25b4"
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
