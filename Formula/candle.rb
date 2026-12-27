class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.111"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.111/candle-0.13.111-darwin-arm64.tar.gz"
      sha256 "d39d5abda165a167a9cb1bcb29b47d8747c58752cb899af34dfb116d9244fd9b"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.111/candle-0.13.111-darwin-x64.tar.gz"
      sha256 "a5dbc7f8e34ae833eca1a25387c5e25d3d69519ef7c19c9b4f8074a3f5e79bb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.111/candle-0.13.111-linux-arm64.tar.gz"
      sha256 "3abe432c9b17183263ff8f75ec64ce3cd9f456c58ef3dc443d712f4db8a21f5e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.111/candle-0.13.111-linux-x64.tar.gz"
      sha256 "9371925714997e7d4e1eb6c5e73113c28b751c807b37f49ecadfd792168821d9"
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
