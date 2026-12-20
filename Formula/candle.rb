class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.102"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.102/candle-0.13.102-darwin-arm64.tar.gz"
      sha256 "0a94137c36b3b0422e54781301cc61de2b1941500352f4a925e49401f2fe3acf"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.102/candle-0.13.102-darwin-x64.tar.gz"
      sha256 "f5ce0525a78319d66ae32298a8b90cd3fac66134a9919b5704ebc1548ec865a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.102/candle-0.13.102-linux-arm64.tar.gz"
      sha256 "30539cf724df1aff5380a6ca566642657d0d54f65f4a410ca7fa6592c46064f3"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.102/candle-0.13.102-linux-x64.tar.gz"
      sha256 "52e14f3899e425ad4e8158dca82088eb36a9b6378e700182a7d2e687a5f24c0c"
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
