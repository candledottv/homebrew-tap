class Candle < Formula
  desc "Wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.15.1"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.1/candle-0.15.1-darwin-arm64.tar.gz"
      sha256 "bf3d487d27cd45d1a1ebd897768c0d14d0c2bc33baa67d3b0fb795d84e39c35f"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.1/candle-0.15.1-darwin-x64.tar.gz"
      sha256 "d1232be0ccc26fd10e69956d044c6783d715ea4334f49cefb479022c54b113b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.1/candle-0.15.1-linux-arm64.tar.gz"
      sha256 "b62513a1ae3b878421627995867ea66e78aba7693364249f1fdcae1b4d02f862"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.15.1/candle-0.15.1-linux-x64.tar.gz"
      sha256 "48b652f2870f40973d01021eca2e25e949a5713de18a8761d5370462e6a2a92f"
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
