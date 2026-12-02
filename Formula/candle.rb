class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.61"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.61/candle-0.13.61-darwin-arm64.tar.gz"
      sha256 "a52db50c069e49778579a78dfa750855d46863b461442a5a10d0efc13236b478"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.61/candle-0.13.61-darwin-x64.tar.gz"
      sha256 "57fccd908da9041da984832a8ca862d288659a156546e60e53fb793ed7215d6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.61/candle-0.13.61-linux-arm64.tar.gz"
      sha256 "ff0513e2eed70f585e730f70c1c18cc8e58f034f5e2d45c7d1cb57dbc4d8bc32"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.61/candle-0.13.61-linux-x64.tar.gz"
      sha256 "6b2d07c9e475ecd2f61776fc0cc841df0139cd298c103c485b8de980709bce8d"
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
