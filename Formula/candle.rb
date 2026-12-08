class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.78"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.78/candle-0.13.78-darwin-arm64.tar.gz"
      sha256 "abb76a47165a6cd5cdf4669c83611ee02280fca838b2a4c22d45162f06ee62b2"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.78/candle-0.13.78-darwin-x64.tar.gz"
      sha256 "92d6ff452e84dcecf586763064d4b0ac578b1312d8b6120237ebea44402495f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.78/candle-0.13.78-linux-arm64.tar.gz"
      sha256 "5df433347070cacb2c2dbfcbefc36d0f2b844839e2d7ed89973260feb3882882"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.78/candle-0.13.78-linux-x64.tar.gz"
      sha256 "fcaf9c3bb847e165333e75d33d24b6f5bdb7ba998c546e9624cbd70055952c83"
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
