class Candle < Formula
  desc "Candle CLI: wallets, API keys and the MCP server from your terminal"
  homepage "https://candle.tv"
  version "0.13.60"
  license "MIT"

  # The security key helper (candle-fido2) loads libfido2 at run time; Homebrew's is the one it finds.
  depends_on "libfido2"

  on_macos do
    # The darwin binaries are linked for macOS 13 or later (minos 13.0) and are not built to run on
    # macOS 12. Inside on_macos on purpose: a top-level `depends_on macos:` makes Homebrew treat the
    # whole formula as macOS-only (Formula#supports_linux? turns false).
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.60/candle-0.13.60-darwin-arm64.tar.gz"
      sha256 "7a0ceb300936092b2c0f720ac387073790f65c56e70858fb1935ccc9e59e5327"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.60/candle-0.13.60-darwin-x64.tar.gz"
      sha256 "bede505103c17e011f57728efde388ea326a392ef7403ab65028ae60a34ed931"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.60/candle-0.13.60-linux-arm64.tar.gz"
      sha256 "72115f2f313958c0139b1fdff90c8c42200d556d1ccf2427d1848353f554fb94"
    end
    on_intel do
      url "https://github.com/candledottv/cli/releases/download/cli-v0.13.60/candle-0.13.60-linux-x64.tar.gz"
      sha256 "9bf12e1506cfe6184c46e6bf48be5c0aeb350c01cbf129f3ba292d1eaebe1ee6"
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
