class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.101"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.101/candle-0.13.101-darwin-arm64.tar.gz"
      sha256 "74b97c8b75bdb85747845e7afd3a1c1b99054e2211ccee916b32294dd94b9667"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.101/candle-0.13.101-darwin-x64.tar.gz"
      sha256 "a93b820a678bab89f8916a06e51df580a64e905af9b745df0da76019de151212"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.101/candle-0.13.101-linux-arm64.tar.gz"
      sha256 "0879c2e2a453790b3ad0f0ffcf797f1a6440b6e83b60d7f74f4f5a00b06a90e9"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.101/candle-0.13.101-linux-x64.tar.gz"
      sha256 "264cbe0a475b5a78f3aa4279e0e2a8af9c00d0ccd7abc5cbccdae63d23ef5803"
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
