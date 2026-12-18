class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.99"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.99/candle-0.13.99-darwin-arm64.tar.gz"
      sha256 "c98b4f35cca16615b6cb7c15b05c7101da805461dbe83dfedde857a5c422d9a1"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.99/candle-0.13.99-darwin-x64.tar.gz"
      sha256 "d50fcad7dbb0ac80fa9e59b3788de8d50002ba73ebe6ae43341c8d0094dfe503"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.99/candle-0.13.99-linux-arm64.tar.gz"
      sha256 "02cb2b3b9a6b862bf0228833e6a60051e47583cc28d9ff40fa985426141d786e"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.99/candle-0.13.99-linux-x64.tar.gz"
      sha256 "70f65ad17a9663f4e89e78a9a44d29343a633b507c45d955f9433ccd6ac4a0b2"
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
