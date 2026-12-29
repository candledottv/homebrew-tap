class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.113"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.113/candle-0.13.113-darwin-arm64.tar.gz"
      sha256 "08137ef882b7a4965c2458342cc91c9d7df43ccc0d01a726bef434b1a21f99c6"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.113/candle-0.13.113-darwin-x64.tar.gz"
      sha256 "a74c8ab8409b3b1fb2c2c109178fcf838e668cd289f7d3944799c7c7c9a943a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.113/candle-0.13.113-linux-arm64.tar.gz"
      sha256 "d2a611bd66ccc086c0b065e23c995dc8d93c2edfc5fa5169534e60f7188e869d"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.113/candle-0.13.113-linux-x64.tar.gz"
      sha256 "b2e1e76c59f18cbf039d04870425c1ffb6d690eb50014c0d6b8b55bceaa921c7"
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
